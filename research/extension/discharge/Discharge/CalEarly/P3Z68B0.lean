import Discharge.CalEarly.P3Z68D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z68B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z68D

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

private def midA : Iv := ⟨⟨false,22611506111561⟩,⟨false,22613543778664⟩⟩
private def halfA : Iv := ⟨⟨false,4012817263983⟩,⟨false,4012880420103⟩⟩
private def midB : Iv := ⟨⟨false,30698189301980⟩,⟨false,30699239713592⟩⟩
private def halfB : Iv := ⟨⟨false,4072815514824⟩,⟨false,4073865926436⟩⟩
private def midDiff : Iv := ⟨⟨true,8086683190422⟩,⟨true,8085695934926⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138807526378⟩,⟨true,4138753318588⟩⟩,
    ⟨⟨false,132014704097⟩,⟨false,132015625802⟩⟩, ⟨⟨false,1176476880⟩,⟨false,1176567689⟩⟩,
    ⟨⟨true,13617251⟩,⟨true,13617126⟩⟩, ⟨⟨true,1044692⟩,⟨true,1044600⟩⟩,
    ⟨⟨false,10920⟩,⟨false,10924⟩⟩, ⟨⟨false,1355⟩,⟨false,1359⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138754150594⟩,⟨false,4138806730246⟩⟩,
    ⟨⟨false,129371247888⟩,⟨false,129407242169⟩⟩, ⟨⟨false,1410516497⟩,⟨false,1411184145⟩⟩,
    ⟨⟨true,11594167⟩,⟨true,11581765⟩⟩, ⟨⟨true,1223562⟩,⟨true,1222313⟩⟩,
    ⟨⟨false,4560⟩,⟨false,4582⟩⟩, ⟨⟨false,1810⟩,⟨false,1818⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1821280931303⟩,⟨false,1821879294097⟩⟩, [
        ⟨⟨false,1809854086974⟩,⟨false,1810458165665⟩⟩,
        ⟨⟨true,202988036411⟩,⟨true,202824083315⟩⟩,
        ⟨⟨false,22761071013⟩,⟨false,22790503525⟩⟩, ⟨⟨true,2562323906⟩,⟨true,2557750267⟩⟩,
        ⟨⟨false,287812719⟩,⟨false,288472860⟩⟩, ⟨⟨true,32520722⟩,⟨true,32429584⟩⟩,
        ⟨⟨false,3658839⟩,⟨false,3671077⟩⟩, ⟨⟨true,414962⟩,⟨true,413330⟩⟩,
        ⟨⟨false,46740⟩,⟨false,46979⟩⟩, ⟨⟨true,5344⟩,⟨true,5272⟩⟩,
        ⟨⟨false,576⟩,⟨false,628⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1821280931303⟩,⟨false,1821879294097⟩⟩,
        ⟨⟨true,204272119456⟩,⟨true,204108172562⟩⟩,
        ⟨⟨false,22905565257⟩,⟨false,22935070113⟩⟩, ⟨⟨true,2578621621⟩,⟨true,2574031434⟩⟩,
        ⟨⟨false,289649652⟩,⟨false,290312624⟩⟩, ⟨⟨true,32728677⟩,⟨true,32637103⟩⟩,
        ⟨⟨false,3682313⟩,⟨false,3694612⟩⟩, ⟨⟨true,417629⟩,⟨true,415988⟩⟩,
        ⟨⟨false,47041⟩,⟨false,47283⟩⟩, ⟨⟨true,5381⟩,⟨true,5304⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3148065517355⟩,⟨false,3149049400197⟩⟩, [
        ⟨⟨false,3130323117288⟩,⟨false,3131316853062⟩⟩,
        ⟨⟨true,331904127756⟩,⟨true,331631996969⟩⟩,
        ⟨⟨false,35348943640⟩,⟨false,35395972570⟩⟩, ⟨⟨true,3797144277⟩,⟨true,3790143573⟩⟩,
        ⟨⟨false,408684138⟩,⟨false,409653065⟩⟩, ⟨⟨true,44434016⟩,⟨true,44305396⟩⟩,
        ⟨⟨false,4827666⟩,⟨false,4844343⟩⟩, ⟨⟨true,530722⟩,⟨true,528550⟩⟩,
        ⟨⟨false,58098⟩,⟨false,58436⟩⟩, ⟨⟨true,6501⟩,⟨true,6374⟩⟩,
        ⟨⟨false,665⟩,⟨false,765⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3148065517355⟩,⟨false,3149049400197⟩⟩,
        ⟨⟨true,333806477635⟩,⟨true,333534404185⟩⟩,
        ⟨⟨false,35554082122⟩,⟨false,35601213891⟩⟩, ⟨⟨true,3819407001⟩,⟨true,3812383195⟩⟩,
        ⟨⟨false,411107520⟩,⟨false,412080285⟩⟩, ⟨⟨true,44699923⟩,⟨true,44570735⟩⟩,
        ⟨⟨false,4856852⟩,⟨false,4873604⟩⟩, ⟨⟨true,533956⟩,⟨true,531771⟩⟩,
        ⟨⟨false,58457⟩,⟨false,58798⟩⟩, ⟨⟨true,6542⟩,⟨true,6411⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4106606869749⟩,⟨false,4107832920085⟩⟩, [
        ⟨⟨false,4085559369605⟩,⟨false,4086798084801⟩⟩,
        ⟨⟨true,411219477264⟩,⟨true,410876291300⟩⟩,
        ⟨⟨false,41939694888⟩,⟨false,41996971895⟩⟩, ⟨⟨true,4347906959⟩,⟨true,4339679990⟩⟩,
        ⟨⟨false,454618161⟩,⟨false,455721534⟩⟩, ⟨⟨true,48296868⟩,⟨true,48154208⟩⟩,
        ⟨⟨false,5150910⟩,⟨false,5169036⟩⟩, ⟨⟨true,558093⟩,⟨true,555747⟩⟩,
        ⟨⟨false,60371⟩,⟨false,60769⟩⟩, ⟨⟨true,6721⟩,⟨true,6543⟩⟩,
        ⟨⟨false,657⟩,⟨false,806⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4106606869749⟩,⟨false,4107832920085⟩⟩,
        ⟨⟨true,413397360590⟩,⟨true,413054279447⟩⟩,
        ⟨⟨false,42167868482⟩,⟨false,42225260400⟩⟩, ⟨⟨true,4372102208⟩,⟨true,4363849745⟩⟩,
        ⟨⟨false,457203655⟩,⟨false,458311188⟩⟩, ⟨⟨true,48576465⟩,⟨true,48433192⟩⟩,
        ⟨⟨false,5181250⟩,⟨false,5199453⟩⟩, ⟨⟨true,561421⟩,⟨true,559068⟩⟩,
        ⟨⟨false,60738⟩,⟨false,61138⟩⟩, ⟨⟨true,6763⟩,⟨true,6582⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4793372018587⟩,⟨false,4794745560827⟩⟩, [
        ⟨⟨false,4770716140197⟩,⟨false,4772104138842⟩⟩,
        ⟨⟨true,458061555198⟩,⟨true,457671775408⟩⟩,
        ⟨⟨false,45147952138⟩,⟨false,45211001834⟩⟩, ⟨⟨true,4569264851⟩,⟨true,4560457437⟩⟩,
        ⟨⟨false,469866509⟩,⟨false,471023053⟩⟩, ⟨⟨true,49358394⟩,⟨true,49211087⟩⟩,
        ⟨⟨false,5224402⟩,⟨false,5242948⟩⟩, ⟨⟨true,563275⟩,⟨true,560854⟩⟩,
        ⟨⟨false,60706⟩,⟨false,61156⟩⟩, ⟨⟨true,6770⟩,⟨true,6544⟩⟩,
        ⟨⟨false,641⟩,⟨false,838⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4793372018587⟩,⟨false,4794745560827⟩⟩,
        ⟨⟨true,460350089328⟩,⟨true,459960445290⟩⟩,
        ⟨⟨false,45383770195⟩,⟨false,45446939237⟩⟩, ⟨⟨true,4593990737⟩,⟨true,4585157046⟩⟩,
        ⟨⟨false,472488855⟩,⟨false,473649648⟩⟩, ⟨⟨true,49640571⟩,⟨true,49492643⟩⟩,
        ⟨⟨false,5254921⟩,⟨false,5273546⟩⟩, ⟨⟨true,566616⟩,⟨true,564190⟩⟩,
        ⟨⟨false,61075⟩,⟨false,61526⟩⟩, ⟨⟨true,6812⟩,⟨true,6583⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5281341431500⟩,⟨false,5282801310985⟩⟩, [
        ⟨⟨false,5257980174648⟩,⟨false,5259455565880⟩⟩,
        ⟨⟨true,484195305867⟩,⟨true,483774952682⟩⟩,
        ⟨⟨false,46555060595⟩,⟨false,46621209846⟩⟩, ⟨⟨true,4645826367⟩,⟨true,4636769066⟩⟩,
        ⟨⟨false,474029346⟩,⟨false,475204182⟩⟩, ⟨⟨true,49588038⟩,⟨true,49439432⟩⟩,
        ⟨⟨false,5236978⟩,⟨false,5255644⟩⟩, ⟨⟨true,564002⟩,⟨true,561528⟩⟩,
        ⟨⟨false,60721⟩,⟨false,61219⟩⟩, ⟨⟨true,6802⟩,⟨true,6528⟩⟩,
        ⟨⟨false,625⟩,⟨false,870⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5281341431500⟩,⟨false,5282801310985⟩⟩,
        ⟨⟨true,486522078988⟩,⟨true,486101877348⟩⟩,
        ⟨⟨false,46792965485⟩,⟨false,46859235555⟩⟩, ⟨⟨true,4670666945⟩,⟨true,4661583153⟩⟩,
        ⟨⟨false,476658008⟩,⟨false,477837112⟩⟩, ⟨⟨true,49870566⟩,⟨true,49721340⟩⟩,
        ⟨⟨false,5267518⟩,⟨false,5286263⟩⟩, ⟨⟨true,567345⟩,⟨true,564864⟩⟩,
        ⟨⟨false,61090⟩,⟨false,61589⟩⟩, ⟨⟨true,6844⟩,⟨true,6567⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5625187378512⟩,⟨false,5626695103188⟩⟩, [
        ⟨⟨false,5601563968049⟩,⟨false,5603087761348⟩⟩,
        ⟨⟨true,497537591603⟩,⟨true,497097101597⟩⟩,
        ⟨⟨false,47077831377⟩,⟨false,47145522354⟩⟩, ⟨⟨true,4666667476⟩,⟨true,4657517736⟩⟩,
        ⟨⟨false,474861695⟩,⟨false,476041574⟩⟩, ⟨⟨true,49622037⟩,⟨true,49473143⟩⟩,
        ⟨⟨false,5238335⟩,⟨false,5257060⟩⟩, ⟨⟨true,564083⟩,⟨true,561560⟩⟩,
        ⟨⟨false,60705⟩,⟨false,61251⟩⟩, ⟨⟨true,6834⟩,⟨true,6512⟩⟩,
        ⟨⟨false,609⟩,⟨false,902⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5625187378512⟩,⟨false,5626695103188⟩⟩,
        ⟨⟨true,499874763347⟩,⟨true,499434430964⟩⟩,
        ⟨⟨false,47316153660⟩,⟨false,47383965883⟩⟩, ⟨⟨true,4691525009⟩,⟨true,4682348739⟩⟩,
        ⟨⟨false,477491047⟩,⟨false,478675198⟩⟩, ⟨⟨true,49904591⟩,⟨true,49755077⟩⟩,
        ⟨⟨false,5268876⟩,⟨false,5287679⟩⟩, ⟨⟨true,567426⟩,⟨true,564896⟩⟩,
        ⟨⟨false,61074⟩,⟨false,61621⟩⟩, ⟨⟨true,6876⟩,⟨true,6551⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5865469896976⟩,⟨false,5867001988602⟩⟩, [
        ⟨⟨false,5841775339449⟩,⟨false,5843323740897⟩⟩,
        ⟨⟨true,503294144357⟩,⟨true,502840298649⟩⟩,
        ⟨⟨false,47219529959⟩,⟨false,47287882703⟩⟩, ⟨⟨true,4670288249⟩,⟨true,4661112821⟩⟩,
        ⟨⟨false,474955123⟩,⟨false,476135944⟩⟩, ⟨⟨true,49624567⟩,⟨true,49475601⟩⟩,
        ⟨⟨false,5238378⟩,⟨false,5257151⟩⟩, ⟨⟨true,564115⟩,⟨true,561544⟩⟩,
        ⟨⟨false,60689⟩,⟨false,61283⟩⟩, ⟨⟨true,6866⟩,⟨true,6496⟩⟩,
        ⟨⟨false,593⟩,⟨false,934⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5865469896976⟩,⟨false,5867001988602⟩⟩,
        ⟨⟨true,505633119683⟩,⟨true,505179432969⟩⟩,
        ⟨⟨false,47457899157⟩,⟨false,47526373235⟩⟩, ⟨⟨true,4695147031⟩,⟨true,4685945070⟩⟩,
        ⟨⟨false,477584510⟩,⟨false,478769602⟩⟩, ⟨⟨true,49907123⟩,⟨true,49757537⟩⟩,
        ⟨⟨false,5268919⟩,⟨false,5287770⟩⟩, ⟨⟨true,567458⟩,⟨true,564880⟩⟩,
        ⟨⟨false,61058⟩,⟨false,61653⟩⟩, ⟨⟨true,6908⟩,⟨true,6535⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6031990278219⟩,⟨false,6033532980348⟩⟩, [
        ⟨⟨false,6008287404779⟩,⟨false,6009846473463⟩⟩,
        ⟨⟨true,504797689469⟩,⟨true,504334897792⟩⟩,
        ⟨⟨false,47236011591⟩,⟨false,47304549984⟩⟩, ⟨⟨true,4670492871⟩,⟨true,4661314037⟩⟩,
        ⟨⟨false,474957708⟩,⟨false,476138624⟩⟩, ⟨⟨true,49624630⟩,⟨true,49475615⟩⟩,
        ⟨⟨false,5238362⟩,⟨false,5257183⟩⟩, ⟨⟨true,564147⟩,⟨true,561528⟩⟩,
        ⟨⟨false,60673⟩,⟨false,61315⟩⟩, ⟨⟨true,6898⟩,⟨true,6480⟩⟩,
        ⟨⟨false,577⟩,⟨false,966⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6031990278219⟩,⟨false,6033532980348⟩⟩,
        ⟨⟨true,507136766255⟩,⟨true,506674133577⟩⟩,
        ⟨⟨false,47474382099⟩,⟨false,47543041838⟩⟩, ⟨⟨true,4695351671⟩,⟨true,4686146301⟩⟩,
        ⟨⟨false,477587095⟩,⟨false,478772283⟩⟩, ⟨⟨true,49907186⟩,⟨true,49757551⟩⟩,
        ⟨⟨false,5268903⟩,⟨false,5287802⟩⟩, ⟨⟨true,567490⟩,⟨true,564864⟩⟩,
        ⟨⟨false,61042⟩,⟨false,61685⟩⟩, ⟨⟨true,6940⟩,⟨true,6519⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6146433869674⟩,⟨false,6147983822018⟩⟩, [
        ⟨⟨false,6122727856006⟩,⟨false,6124294203700⟩⟩,
        ⟨⟨true,504114311392⟩,⟨true,503645443115⟩⟩,
        ⟨⟨false,47242222171⟩,⟨false,47310842421⟩⟩, ⟨⟨true,4670429160⟩,⟨true,4661249083⟩⟩,
        ⟨⟨false,474958391⟩,⟨false,476139367⟩⟩, ⟨⟨true,49624643⟩,⟨true,49475580⟩⟩,
        ⟨⟨false,5238346⟩,⟨false,5257215⟩⟩, ⟨⟨true,564164⟩,⟨true,561497⟩⟩,
        ⟨⟨false,60657⟩,⟨false,61347⟩⟩, ⟨⟨true,6915⟩,⟨true,6449⟩⟩,
        ⟨⟨false,561⟩,⟨false,998⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6146433869674⟩,⟨false,6147983822018⟩⟩,
        ⟨⟨true,506453355871⟩,⟨true,505984646876⟩⟩,
        ⟨⟨false,47480593032⟩,⟨false,47549334632⟩⟩, ⟨⟨true,4695287956⟩,⟨true,4686081343⟩⟩,
        ⟨⟨false,477587778⟩,⟨false,478773026⟩⟩, ⟨⟨true,49907199⟩,⟨true,49757516⟩⟩,
        ⟨⟨false,5268887⟩,⟨false,5287834⟩⟩, ⟨⟨true,567507⟩,⟨true,564833⟩⟩,
        ⟨⟨false,61026⟩,⟨false,61717⟩⟩, ⟨⟨true,6957⟩,⟨true,6488⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6224433637377⟩,⟨false,6225991812679⟩⟩, [
        ⟨⟨false,6200709545375⟩,⟨false,6202284196285⟩⟩,
        ⟨⟨true,502473643416⟩,⟨true,502000583790⟩⟩,
        ⟨⟨false,47278209935⟩,⟨false,47346997787⟩⟩, ⟨⟨true,4669609575⟩,⟨true,4660423642⟩⟩,
        ⟨⟨false,474977669⟩,⟨false,476158859⟩⟩, ⟨⟨true,49624199⟩,⟨true,49475085⟩⟩,
        ⟨⟨false,5238336⟩,⟨false,5257253⟩⟩, ⟨⟨true,564180⟩,⟨true,561465⟩⟩,
        ⟨⟨false,60641⟩,⟨false,61379⟩⟩, ⟨⟨true,6931⟩,⟨true,6417⟩⟩,
        ⟨⟨false,545⟩,⟨false,1030⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6224433637377⟩,⟨false,6225991812679⟩⟩,
        ⟨⟨true,504812276050⟩,⟨true,504339376766⟩⟩,
        ⟨⟨false,47516590488⟩,⟨false,47585499693⟩⟩, ⟨⟨true,4694468136⟩,⟨true,4685255664⟩⟩,
        ⟨⟨false,477607062⟩,⟨false,478792521⟩⟩, ⟨⟨true,49906755⟩,⟨true,49757021⟩⟩,
        ⟨⟨false,5268877⟩,⟨false,5287872⟩⟩, ⟨⟨true,567523⟩,⟨true,564801⟩⟩,
        ⟨⟨false,61010⟩,⟨false,61749⟩⟩, ⟨⟨true,6973⟩,⟨true,6456⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6277154442797⟩,⟨false,6278720410460⟩⟩, [
        ⟨⟨false,6253395272524⟩,⟨false,6254977809006⟩⟩,
        ⟨⟨true,500567842651⟩,⟨true,500091855381⟩⟩,
        ⟨⟨false,47348148248⟩,⟨false,47417136917⟩⟩, ⟨⟨true,4667006830⟩,⟨true,4657809935⟩⟩,
        ⟨⟨false,475075811⟩,⟨false,476257600⟩⟩, ⟨⟨true,49620474⟩,⟨true,49471285⟩⟩,
        ⟨⟨false,5238457⟩,⟨false,5257422⟩⟩, ⟨⟨true,564196⟩,⟨true,561433⟩⟩,
        ⟨⟨false,60625⟩,⟨false,61411⟩⟩, ⟨⟨true,6947⟩,⟨true,6385⟩⟩,
        ⟨⟨false,529⟩,⟨false,1062⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6277154442797⟩,⟨false,6278720410460⟩⟩,
        ⟨⟨true,502905169850⟩,⟨true,502429344627⟩⟩,
        ⟨⟨false,47586578047⟩,⟨false,47655688055⟩⟩, ⟨⟨true,4691863509⟩,⟨true,4682640071⟩⟩,
        ⟨⟨false,477705280⟩,⟨false,478891334⟩⟩, ⟨⟨true,49903026⟩,⟨true,49753218⟩⟩,
        ⟨⟨false,5268998⟩,⟨false,5288041⟩⟩, ⟨⟨true,567539⟩,⟨true,564769⟩⟩,
        ⟨⟨false,60994⟩,⟨false,61781⟩⟩, ⟨⟨true,6989⟩,⟨true,6424⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6312493719691⟩,⟨false,6314066419348⟩⟩, [
        ⟨⟨false,6288687517893⟩,⟨false,6290276872385⟩⟩,
        ⟨⟨true,498754796237⟩,⟨true,498276741667⟩⟩,
        ⟨⟨false,47441961530⟩,⟨false,47511149114⟩⟩, ⟨⟨true,4662117658⟩,⟨true,4652905883⟩⟩,
        ⟨⟨false,475332389⟩,⟨false,476515236⟩⟩, ⟨⟨true,49606938⟩,⟨true,49457635⟩⟩,
        ⟨⟨false,5239154⟩,⟨false,5258171⟩⟩, ⟨⟨true,564181⟩,⟨true,561370⟩⟩,
        ⟨⟨false,60609⟩,⟨false,61443⟩⟩, ⟨⟨true,6963⟩,⟨true,6353⟩⟩,
        ⟨⟨false,513⟩,⟨false,1094⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6312493719691⟩,⟨false,6314066419348⟩⟩,
        ⟨⟨true,501089672446⟩,⟨true,500611781899⟩⟩,
        ⟨⟨false,47680519969⟩,⟨false,47749828901⟩⟩, ⟨⟨true,4686967541⟩,⟨true,4677729213⟩⟩,
        ⟨⟨false,477962217⟩,⟨false,479149335⟩⟩, ⟨⟨true,49889471⟩,⟨true,49739550⟩⟩,
        ⟨⟨false,5269696⟩,⟨false,5288790⟩⟩, ⟨⟨true,567524⟩,⟨true,564706⟩⟩,
        ⟨⟨false,60978⟩,⟨false,61813⟩⟩, ⟨⟨true,7005⟩,⟨true,6392⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6335985729616⟩,⟨false,6337563914623⟩⟩, [
        ⟨⟨false,6312127123391⟩,⟨false,6313722033587⟩⟩,
        ⟨⟨true,497192861595⟩,⟨true,496713335221⟩⟩,
        ⟨⟨false,47546491587⟩,⟨false,47615858394⟩⟩, ⟨⟨true,4655091780⟩,⟨true,4645862766⟩⟩,
        ⟨⟨false,475806639⟩,⟨false,476991023⟩⟩, ⟨⟨true,49574812⟩,⟨true,49425338⟩⟩,
        ⟨⟨false,5241319⟩,⟨false,5260394⟩⟩, ⟨⟨true,564055⟩,⟨true,561195⟩⟩,
        ⟨⟨false,60595⟩,⟨false,61477⟩⟩, ⟨⟨true,6979⟩,⟨true,6321⟩⟩,
        ⟨⟨false,497⟩,⟨false,1126⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6335985729616⟩,⟨false,6337563914623⟩⟩,
        ⟨⟨true,499524215589⟩,⟨true,499044855118⟩⟩,
        ⟨⟨false,47785287789⟩,⟨false,47854775982⟩⟩, ⟨⟨true,4679925544⟩,⟨true,4670669965⟩⟩,
        ⟨⟨false,478437562⟩,⟨false,479626222⟩⟩, ⟨⟨true,49857270⟩,⟨true,49707177⟩⟩,
        ⟨⟨false,5271864⟩,⟨false,5291017⟩⟩, ⟨⟨true,567397⟩,⟨true,564531⟩⟩,
        ⟨⟨false,60964⟩,⟨false,61847⟩⟩, ⟨⟨true,7021⟩,⟨true,6360⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6351472811200⟩,⟨false,6353055283212⟩⟩, [
        ⟨⟨false,6327562056114⟩,⟨false,6329161306261⟩⟩,
        ⟨⟨true,495927745544⟩,⟨true,495447155707⟩⟩,
        ⟨⟨false,47650482352⟩,⟨false,47720001945⟩⟩, ⟨⟨true,4646519130⟩,⟨true,4637272250⟩⟩,
        ⟨⟨false,476515369⟩,⟨false,477701675⟩⟩, ⟨⟨true,49516075⟩,⟨true,49366361⟩⟩,
        ⟨⟨false,5246180⟩,⟨false,5265324⟩⟩, ⟨⟨true,563670⟩,⟨true,560760⟩⟩,
        ⟨⟨false,60605⟩,⟨false,61535⟩⟩, ⟨⟨true,6995⟩,⟨true,6289⟩⟩,
        ⟨⟨false,481⟩,⟨false,1158⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6351472811200⟩,⟨false,6353055283212⟩⟩,
        ⟨⟨true,498254800511⟩,⟨true,497774378319⟩⟩,
        ⟨⟨false,47889633970⟩,⟨false,47959275033⟩⟩, ⟨⟨true,4671323421⟩,⟨true,4662049959⟩⟩,
        ⟨⟨false,479148741⟩,⟨false,480339328⟩⟩, ⟨⟨true,49798326⟩,⟨true,49647993⟩⟩,
        ⟨⟨false,5276744⟩,⟨false,5295962⟩⟩, ⟨⟨true,567011⟩,⟨true,564095⟩⟩,
        ⟨⟨false,60974⟩,⟨false,61906⟩⟩, ⟨⟨true,7037⟩,⟨true,6328⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6361598064328⟩,⟨false,6363183780839⟩⟩, [
        ⟨⟨false,6337639290798⟩,⟨false,6339241822667⟩⟩,
        ⟨⟨true,494946676503⟩,⟨true,494465304974⟩⟩,
        ⟨⟨false,47746189478⟩,⟨false,47815834655⟩⟩, ⟨⟨true,4637163284⟩,⟨true,4627899193⟩⟩,
        ⟨⟨false,477431837⟩,⟨false,478620312⟩⟩, ⟨⟨true,49426137⟩,⟨true,49276121⟩⟩,
        ⟨⟨false,5255004⟩,⟨false,5274225⟩⟩, ⟨⟨true,562821⟩,⟨true,559862⟩⟩,
        ⟨⟨false,60666⟩,⟨false,61645⟩⟩, ⟨⟨true,7011⟩,⟨true,6257⟩⟩,
        ⟨⟨false,465⟩,⟨false,1190⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6361598064328⟩,⟨false,6363183780839⟩⟩,
        ⟨⟨true,497269037319⟩,⟨true,496787834731⟩⟩,
        ⟨⟨false,47985800915⟩,⟨false,48055567692⟩⟩, ⟨⟨true,4661922439⟩,⟨true,4652631730⟩⟩,
        ⟨⟨false,480069646⟩,⟨false,481262408⟩⟩, ⟨⟨true,49707949⟩,⟨true,49557316⟩⟩,
        ⟨⟨false,5285613⟩,⟨false,5304909⟩⟩, ⟨⟨true,566158⟩,⟨true,563193⟩⟩,
        ⟨⟨false,61036⟩,⟨false,62017⟩⟩, ⟨⟨true,7053⟩,⟨true,6296⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6368162978975⟩,⟨false,6369751087556⟩⟩, [
        ⟨⟨false,6344162464856⟩,⟨false,6345767413295⟩⟩,
        ⟨⟨true,494210811328⟩,⟨true,493728867714⟩⟩,
        ⟨⟨false,47829328552⟩,⟨false,47899074156⟩⟩, ⟨⟨true,4627755683⟩,⟨true,4618475878⟩⟩,
        ⟨⟨false,478497996⟩,⟨false,479688766⟩⟩, ⟨⟨true,49305140⟩,⟨true,49154771⟩⟩,
        ⟨⟨false,5268740⟩,⟨false,5288048⟩⟩, ⟨⟨true,561279⟩,⟨true,558265⟩⟩,
        ⟨⟨false,60820⟩,⟨false,61848⟩⟩, ⟨⟨true,7015⟩,⟨true,6213⟩⟩,
        ⟨⟨false,449⟩,⟨false,1222⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6368162978975⟩,⟨false,6369751087556⟩⟩,
        ⟨⟨true,496528448868⟩,⟨true,496046674933⟩⟩,
        ⟨⟨false,48069475281⟩,⟨false,48139342660⟩⟩, ⟨⟨true,4652454077⟩,⟨true,4643147609⟩⟩,
        ⟨⟨false,481142710⟩,⟨false,482337780⟩⟩, ⟨⟨true,49586165⟩,⟨true,49435179⟩⟩,
        ⟨⟨false,5299437⟩,⟨false,5318823⟩⟩, ⟨⟨true,564604⟩,⟨true,561588⟩⟩,
        ⟨⟨false,61192⟩,⟨false,62221⟩⟩, ⟨⟨true,7056⟩,⟨true,6251⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5262220560676⟩,⟨false,5268558457556⟩⟩, [
        ⟨⟨false,5230476978024⟩,⟨false,5236819491821⟩⟩,
        ⟨⟨true,575710123497⟩,⟨true,574575914066⟩⟩,
        ⟨⟨false,63203066107⟩,⟨false,63376620598⟩⟩, ⟨⟨true,6986142900⟩,⟨true,6961577584⟩⟩,
        ⟨⟨false,767802120⟩,⟨false,771120781⟩⟩, ⟨⟨true,85226872⟩,⟨true,84792128⟩⟩,
        ⟨⟨false,9376000⟩,⟨false,9431748⟩⟩, ⟨⟨true,1045118⟩,⟨true,1038058⟩⟩,
        ⟨⟨false,115055⟩,⟨false,115969⟩⟩, ⟨⟨true,12900⟩,⟨true,12750⟩⟩,
        ⟨⟨false,1393⟩,⟨false,1456⟩⟩, ⟨⟨true,185⟩,⟨true,132⟩⟩], [
        ⟨⟨false,5262220560676⟩,⟨false,5268558457556⟩⟩,
        ⟨⟨true,579208807956⟩,⟨true,578072376243⟩⟩,
        ⟨⟨false,63588698824⟩,⟨false,63762803680⟩⟩, ⟨⟨true,7028825483⟩,⟨true,7004165227⟩⟩,
        ⟨⟨false,772511349⟩,⟨false,775844334⟩⟩, ⟨⟨true,85750282⟩,⟨true,85313516⟩⟩,
        ⟨⟨false,9433797⟩,⟨false,9489820⟩⟩, ⟨⟨true,1051569⟩,⟨true,1044471⟩⟩,
        ⟨⟨false,115769⟩,⟨false,116685⟩⟩, ⟨⟨true,12982⟩,⟨true,12829⟩⟩,
        ⟨⟨false,1403⟩,⟨false,1467⟩⟩, ⟨⟨true,185⟩,⟨true,133⟩⟩, ⟨⟨true,9⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8595036248340⟩,⟨false,8604893194238⟩⟩, [
        ⟨⟨false,8548006301119⟩,⟨false,8557873958763⟩⟩,
        ⟨⟨true,893883409686⟩,⟨true,892148434368⟩⟩,
        ⟨⟨false,93657428222⟩,⟨false,93914265622⟩⟩, ⟨⟨true,9922318034⟩,⟨true,9887245015⟩⟩,
        ⟨⟨false,1049353844⟩,⟨false,1053928963⟩⟩, ⟨⟨true,112513723⟩,⟨true,111933800⟩⟩,
        ⟨⟨false,11996861⟩,⟨false,12069019⟩⟩, ⟨⟨true,1300450⟩,⟨true,1291538⟩⟩,
        ⟨⟨false,139596⟩,⟨false,140744⟩⟩, ⟨⟨true,15327⟩,⟨true,15109⟩⟩,
        ⟨⟨false,1602⟩,⟨false,1714⟩⟩, ⟨⟨true,234⟩,⟨true,130⟩⟩], [
        ⟨⟨false,8595036248340⟩,⟨false,8604893194238⟩⟩,
        ⟨⟨true,898851295138⟩,⟨true,897113426923⟩⟩,
        ⟨⟨false,94184386106⟩,⟨false,94441961221⟩⟩, ⟨⟨true,9978654606⟩,⟨true,9943456562⟩⟩,
        ⟨⟨false,1055378645⟩,⟨false,1059972177⟩⟩, ⟨⟨true,113164891⟩,⟨true,112582435⟩⟩,
        ⟨⟨false,12066991⟩,⟨false,12139477⟩⟩, ⟨⟨true,1308102⟩,⟨true,1299150⟩⟩,
        ⟨⟨false,140427⟩,⟨false,141575⟩⟩, ⟨⟨true,15424⟩,⟨true,15200⟩⟩,
        ⟨⟨false,1612⟩,⟨false,1728⟩⟩, ⟨⟨true,234⟩,⟨true,131⟩⟩, ⟨⟨true,25⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10687851144650⟩,⟨false,10699607137650⟩⟩, [
        ⟨⟨false,10633849816530⟩,⟨false,10645621340971⟩⟩,
        ⟨⟨true,1064227572954⟩,⟨true,1062180480269⟩⟩,
        ⟨⟨false,107552635241⟩,⟨false,107848059992⟩⟩,
        ⟨⟨true,11064899801⟩,⟨true,11025572662⟩⟩, ⟨⟨false,1142833610⟩,⟨false,1147849623⟩⟩,
        ⟨⟨true,120252446⟩,⟨true,119628517⟩⟩, ⟨⟨false,12631694⟩,⟨false,12708157⟩⟩,
        ⟨⟨true,1353369⟩,⟨true,1344016⟩⟩, ⟨⟨false,143924⟩,⟨false,145155⟩⟩,
        ⟨⟨true,15716⟩,⟨true,15448⟩⟩, ⟨⟨false,1607⟩,⟨false,1768⟩⟩, ⟨⟨true,266⟩,⟨true,114⟩⟩], [
        ⟨⟨false,10687851144650⟩,⟨false,10699607137650⟩⟩,
        ⟨⟨true,1069766727141⟩,⟨true,1067716588485⟩⟩,
        ⟨⟨false,108126493630⟩,⟨false,108422714518⟩⟩,
        ⟨⟨true,11125105647⟩,⟨true,11085644826⟩⟩, ⟨⟨false,1149176928⟩,⟨false,1154212396⟩⟩,
        ⟨⟨true,120930067⟩,⟨true,120303492⟩⟩, ⟨⟨false,12704006⟩,⟨false,12780810⟩⟩,
        ⟨⟨true,1361206⟩,⟨true,1351809⟩⟩, ⟨⟨false,144771⟩,⟨false,146002⟩⟩,
        ⟨⟨true,15815⟩,⟨true,15539⟩⟩, ⟨⟨false,1617⟩,⟨false,1782⟩⟩, ⟨⟨true,266⟩,⟨true,115⟩⟩,
        ⟨⟨true,41⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11990800721841⟩,⟨false,12003545675941⟩⟩, [
        ⟨⟨false,11933841638021⟩,⟨false,11946605240046⟩⟩,
        ⟨⟨true,1151780695040⟩,⟨true,1149574088397⟩⟩,
        ⟨⟨false,113449635380⟩,⟨false,113762241620⟩⟩,
        ⟨⟨true,11465864921⟩,⟨true,11424928935⟩⟩, ⟨⟨false,1169974705⟩,⟨false,1175131075⟩⟩,
        ⟨⟨true,122115115⟩,⟨true,121479417⟩⟩, ⟨⟨false,12758322⟩,⟨false,12835774⟩⟩,
        ⟨⟨true,1362158⟩,⟨true,1352690⟩⟩, ⟨⟨false,144500⟩,⟨false,145782⟩⟩,
        ⟨⟨true,15783⟩,⟨true,15465⟩⟩, ⟨⟨false,1591⟩,⟨false,1800⟩⟩, ⟨⟨true,298⟩,⟨true,98⟩⟩], [
        ⟨⟨false,11990800721841⟩,⟨false,12003545675941⟩⟩,
        ⟨⟨true,1157520167773⟩,⟨true,1155310502656⟩⟩,
        ⟨⟨false,114037107072⟩,⟨false,114350525851⟩⟩,
        ⟨⟨true,11527001349⟩,⟨true,11485929481⟩⟩, ⟨⟨false,1176381544⟩,⟨false,1181557597⟩⟩,
        ⟨⟨true,122797116⟩,⟨true,122158752⟩⟩, ⟨⟨false,12830935⟩,⟨false,12908728⟩⟩,
        ⟨⟨true,1370016⟩,⟨true,1360502⟩⟩, ⟨⟨false,145347⟩,⟨false,146632⟩⟩,
        ⟨⟨true,15882⟩,⟨true,15557⟩⟩, ⟨⟨false,1601⟩,⟨false,1814⟩⟩, ⟨⟨true,298⟩,⟨true,99⟩⟩,
        ⟨⟨true,57⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12795070352444⟩,⟨false,12808306467387⟩⟩, [
        ⟨⟨false,12736979180460⟩,⟨false,12750235673766⟩⟩,
        ⟨⟨true,1194309506804⟩,⟨true,1192022587235⟩⟩,
        ⟨⟨false,115706830233⟩,⟨false,116026682952⟩⟩,
        ⟨⟨true,11587149994⟩,⟨true,11545662319⟩⟩, ⟨⟨false,1176469117⟩,⟨false,1181664285⟩⟩,
        ⟨⟨true,122468973⟩,⟨true,121830640⟩⟩, ⟨⟨false,12777398⟩,⟨false,12855054⟩⟩,
        ⟨⟨true,1363237⟩,⟨true,1353709⟩⟩, ⟨⟨false,144532⟩,⟨false,145863⟩⟩,
        ⟨⟨true,15815⟩,⟨true,15449⟩⟩, ⟨⟨false,1575⟩,⟨false,1832⟩⟩, ⟨⟨true,330⟩,⟨true,82⟩⟩], [
        ⟨⟨false,12795070352444⟩,⟨false,12808306467387⟩⟩,
        ⟨⟨true,1200109523180⟩,⟨true,1197819555013⟩⟩,
        ⟨⟨false,116297559195⟩,⟨false,116618228499⟩⟩,
        ⟨⟨true,11648463058⟩,⟨true,11606839028⟩⟩, ⟨⟨false,1182885534⟩,⟨false,1188100423⟩⟩,
        ⟨⟨true,123151498⟩,⟨true,122510499⟩⟩, ⟨⟨false,12850041⟩,⟨false,12928035⟩⟩,
        ⟨⟨true,1371095⟩,⟨true,1361525⟩⟩, ⟨⟨false,145379⟩,⟨false,146714⟩⟩,
        ⟨⟨true,15914⟩,⟨true,15541⟩⟩, ⟨⟨false,1585⟩,⟨false,1846⟩⟩, ⟨⟨true,330⟩,⟨true,83⟩⟩,
        ⟨⟨true,73⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13287283260665⟩,⟨false,13300746992824⟩⟩, [
        ⟨⟨false,13228824001437⟩,⟨false,13242308933925⟩⟩,
        ⟨⟨true,1213235776310⟩,⟨true,1210908760802⟩⟩,
        ⟨⟨false,116440484293⟩,⟨false,116763160784⟩⟩,
        ⟨⟨true,11616126701⟩,⟨true,11574476416⟩⟩, ⟨⟨false,1177612455⟩,⟨false,1182816235⟩⟩,
        ⟨⟨true,122515223⟩,⟨true,121876428⟩⟩, ⟨⟨false,12779228⟩,⟨false,12856948⟩⟩,
        ⟨⟨true,1363338⟩,⟨true,1353760⟩⟩, ⟨⟨false,144516⟩,⟨false,145895⟩⟩,
        ⟨⟨true,15847⟩,⟨true,15433⟩⟩, ⟨⟨false,1559⟩,⟨false,1864⟩⟩, ⟨⟨true,362⟩,⟨true,66⟩⟩], [
        ⟨⟨false,13287283260665⟩,⟨false,13300746992824⟩⟩,
        ⟨⟨true,1219050243114⟩,⟨true,1216720184980⟩⟩,
        ⟨⟨false,117031786889⟩,⟨false,117355280803⟩⟩,
        ⟨⟨true,11677462825⟩,⟨true,11635676103⟩⟩, ⟨⟨false,1184029799⟩,⟨false,1189253307⟩⟩,
        ⟨⟨true,123197789⟩,⟨true,122556322⟩⟩, ⟨⟨false,12851873⟩,⟨false,12929930⟩⟩,
        ⟨⟨true,1371196⟩,⟨true,1361576⟩⟩, ⟨⟨false,145363⟩,⟨false,146746⟩⟩,
        ⟨⟨true,15946⟩,⟨true,15525⟩⟩, ⟨⟨false,1569⟩,⟨false,1878⟩⟩, ⟨⟨true,362⟩,⟨true,67⟩⟩,
        ⟨⟨true,89⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13585946378710⟩,⟨false,13599503966168⟩⟩, [
        ⟨⟨false,13527399111300⟩,⟨false,13540978209549⟩⟩,
        ⟨⟨true,1220380627450⟩,⟨true,1218033517576⟩⟩,
        ⟨⟨false,116615684352⟩,⟨false,116939315246⟩⟩,
        ⟨⟨true,11620587290⟩,⟨true,11578900699⟩⟩, ⟨⟨false,1177726760⟩,⟨false,1182931834⟩⟩,
        ⟨⟨true,122518295⟩,⟨true,121879421⟩⟩, ⟨⟨false,12779285⟩,⟨false,12857055⟩⟩,
        ⟨⟨true,1363370⟩,⟨true,1353744⟩⟩, ⟨⟨false,144500⟩,⟨false,145927⟩⟩,
        ⟨⟨true,15879⟩,⟨true,15417⟩⟩, ⟨⟨false,1543⟩,⟨false,1896⟩⟩, ⟨⟨true,394⟩,⟨true,50⟩⟩], [
        ⟨⟨false,13585946378710⟩,⟨false,13599503966168⟩⟩,
        ⟨⟨true,1226197315123⟩,⟨true,1223847164057⟩⟩,
        ⟨⟨false,117207044364⟩,⟨false,117531492820⟩⟩,
        ⟨⟨true,11681924933⟩,⟨true,11640101901⟩⟩, ⟨⟨false,1184144144⟩,⟨false,1189368948⟩⟩,
        ⟨⟨true,123200861⟩,⟨true,122559316⟩⟩, ⟨⟨false,12851930⟩,⟨false,12930037⟩⟩,
        ⟨⟨true,1371228⟩,⟨true,1361560⟩⟩, ⟨⟨false,145347⟩,⟨false,146778⟩⟩,
        ⟨⟨true,15978⟩,⟨true,15509⟩⟩, ⟨⟨false,1553⟩,⟨false,1910⟩⟩, ⟨⟨true,394⟩,⟨true,51⟩⟩,
        ⟨⟨true,105⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13765621297309⟩,⟨false,13779208735303⟩⟩, [
        ⟨⟨false,13707064687917⟩,⟨false,13720673700485⟩⟩,
        ⟨⟨true,1222052010083⟩,⟨true,1219694593635⟩⟩,
        ⟨⟨false,116634195168⟩,⟨false,116958043365⟩⟩,
        ⟨⟨true,11620818313⟩,⟨true,11579127718⟩⟩, ⟨⟨false,1177729684⟩,⟨false,1182934865⟩⟩,
        ⟨⟨true,122518362⟩,⟨true,121879440⟩⟩, ⟨⟨false,12779269⟩,⟨false,12857087⟩⟩,
        ⟨⟨true,1363402⟩,⟨true,1353728⟩⟩, ⟨⟨false,144484⟩,⟨false,145959⟩⟩,
        ⟨⟨true,15911⟩,⟨true,15401⟩⟩, ⟨⟨false,1527⟩,⟨false,1928⟩⟩, ⟨⟨true,426⟩,⟨true,34⟩⟩], [
        ⟨⟨false,13765621297309⟩,⟨false,13779208735303⟩⟩,
        ⟨⟨true,1227868812278⟩,⟨true,1225508354622⟩⟩,
        ⟨⟨false,117225556662⟩,⟨false,117550222433⟩⟩,
        ⟨⟨true,11682155978⟩,⟨true,11640328941⟩⟩, ⟨⟨false,1184147068⟩,⟨false,1189371979⟩⟩,
        ⟨⟨true,123200928⟩,⟨true,122559335⟩⟩, ⟨⟨false,12851914⟩,⟨false,12930069⟩⟩,
        ⟨⟨true,1371260⟩,⟨true,1361544⟩⟩, ⟨⟨false,145331⟩,⟨false,146810⟩⟩,
        ⟨⟨true,16010⟩,⟨true,15493⟩⟩, ⟨⟨false,1537⟩,⟨false,1942⟩⟩, ⟨⟨true,426⟩,⟨true,35⟩⟩,
        ⟨⟨true,121⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13872783211398⟩,⟨false,13886387453605⟩⟩, [
        ⟨⟨false,13814224056454⟩,⟨false,13827849899085⟩⟩,
        ⟨⟨true,1221473444027⟩,⟨true,1219110078678⟩⟩,
        ⟨⟨false,116639224161⟩,⟨false,116963144661⟩⟩,
        ⟨⟨true,11620769146⟩,⟨true,11579077511⟩⟩, ⟨⟨false,1177730183⟩,⟨false,1182935420⟩⟩,
        ⟨⟨true,122518377⟩,⟨true,121879407⟩⟩, ⟨⟨false,12779253⟩,⟨false,12857119⟩⟩,
        ⟨⟨true,1363419⟩,⟨true,1353697⟩⟩, ⟨⟨false,144468⟩,⟨false,145991⟩⟩,
        ⟨⟨true,15928⟩,⟨true,15370⟩⟩, ⟨⟨false,1511⟩,⟨false,1960⟩⟩, ⟨⟨true,443⟩,⟨true,3⟩⟩], [
        ⟨⟨false,13872783211398⟩,⟨false,13886387453605⟩⟩,
        ⟨⟨true,1227290221263⟩,⟨true,1224923814935⟩⟩,
        ⟨⟨false,117230585916⟩,⟨false,117555323993⟩⟩,
        ⟨⟨true,11682106808⟩,⟨true,11640278732⟩⟩, ⟨⟨false,1184147567⟩,⟨false,1189372534⟩⟩,
        ⟨⟨true,123200943⟩,⟨true,122559302⟩⟩, ⟨⟨false,12851898⟩,⟨false,12930101⟩⟩,
        ⟨⟨true,1371277⟩,⟨true,1361513⟩⟩, ⟨⟨false,145315⟩,⟨false,146842⟩⟩,
        ⟨⟨true,16027⟩,⟨true,15462⟩⟩, ⟨⟨false,1521⟩,⟨false,1974⟩⟩, ⟨⟨true,443⟩,⟨true,4⟩⟩,
        ⟨⟨true,137⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13936146011704⟩,⟨false,13949770216336⟩⟩, [
        ⟨⟨false,13877573316204⟩,⟨false,13891219189110⟩⟩,
        ⟨⟨true,1220195169242⟩,⟨true,1217827839208⟩⟩,
        ⟨⟨false,116666159461⟩,⟨false,116990229193⟩⟩,
        ⟨⟨true,11620178812⟩,⟨true,11578482310⟩⟩, ⟨⟨false,1177743559⟩,⟨false,1182948979⟩⟩,
        ⟨⟨true,122518088⟩,⟨true,121879065⟩⟩, ⟨⟨false,12779239⟩,⟨false,12857154⟩⟩,
        ⟨⟨true,1363435⟩,⟨true,1353665⟩⟩, ⟨⟨false,144452⟩,⟨false,146023⟩⟩,
        ⟨⟨true,15944⟩,⟨true,15338⟩⟩, ⟨⟨false,1495⟩,⟨false,1992⟩⟩, ⟨⟨true,459⟩,⟨false,29⟩⟩], [
        ⟨⟨false,13936146011704⟩,⟨false,13949770216336⟩⟩,
        ⟨⟨true,1226011649664⟩,⟨true,1223641279431⟩⟩,
        ⟨⟨false,117257527952⟩,⟨false,117582415254⟩⟩,
        ⟨⟨true,11681516316⟩,⟨true,11639683373⟩⟩, ⟨⟨false,1184160949⟩,⟨false,1189386095⟩⟩,
        ⟨⟨true,123200654⟩,⟨true,122558960⟩⟩, ⟨⟨false,12851884⟩,⟨false,12930136⟩⟩,
        ⟨⟨true,1371293⟩,⟨true,1361481⟩⟩, ⟨⟨false,145299⟩,⟨false,146874⟩⟩,
        ⟨⟨true,16043⟩,⟨true,15430⟩⟩, ⟨⟨false,1505⟩,⟨false,2006⟩⟩, ⟨⟨true,459⟩,⟨false,28⟩⟩,
        ⟨⟨true,153⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13973291371137⟩,⟨false,13986933323222⟩⟩, [
        ⟨⟨false,13914695467380⟩,⟨false,13928359157046⟩⟩,
        ⟨⟨true,1218894520354⟩,⟨true,1216524431166⟩⟩,
        ⟨⟨false,116712403646⟩,⟨false,117036648862⟩⟩,
        ⟨⟨true,11618510724⟩,⟨true,11576805257⟩⟩, ⟨⟨false,1177804547⟩,⟨false,1183010434⟩⟩,
        ⟨⟨true,122515851⟩,⟨true,121876761⟩⟩, ⟨⟨false,12779299⟩,⟨false,12857263⟩⟩,
        ⟨⟨true,1363451⟩,⟨true,1353633⟩⟩, ⟨⟨false,144436⟩,⟨false,146055⟩⟩,
        ⟨⟨true,15960⟩,⟨true,15306⟩⟩, ⟨⟨false,1479⟩,⟨false,2024⟩⟩, ⟨⟨true,475⟩,⟨false,61⟩⟩], [
        ⟨⟨false,13973291371137⟩,⟨false,13986933323222⟩⟩,
        ⟨⟨true,1224710163688⟩,⟨true,1222337035344⟩⟩,
        ⟨⟨false,117303802750⟩,⟨false,117628865550⟩⟩,
        ⟨⟨true,11679847092⟩,⟨true,11638005186⟩⟩, ⟨⟨false,1184221979⟩,⟨false,1189447592⟩⟩,
        ⟨⟨true,123198415⟩,⟨true,122556655⟩⟩, ⟨⟨false,12851944⟩,⟨false,12930245⟩⟩,
        ⟨⟨true,1371309⟩,⟨true,1361449⟩⟩, ⟨⟨false,145283⟩,⟨false,146906⟩⟩,
        ⟨⟨true,16059⟩,⟨true,15398⟩⟩, ⟨⟨false,1489⟩,⟨false,2038⟩⟩, ⟨⟨true,475⟩,⟨false,60⟩⟩,
        ⟨⟨true,169⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13994881292900⟩,⟨false,14008537170845⟩⟩, [
        ⟨⟨false,13936258179769⟩,⟨false,13949935849317⟩⟩,
        ⟨⟨true,1217816926329⟩,⟨true,1215444874839⟩⟩,
        ⟨⟨false,116766648722⟩,⟨false,117091062845⟩⟩,
        ⟨⟨true,11615760049⟩,⟨true,11574042610⟩⟩, ⟨⟨false,1177945018⟩,⟨false,1183151723⟩⟩,
        ⟨⟨true,122508649⟩,⟨true,121869463⟩⟩, ⟨⟨false,12779650⟩,⟨false,12857665⟩⟩,
        ⟨⟨true,1363456⟩,⟨true,1353590⟩⟩, ⟨⟨false,144420⟩,⟨false,146087⟩⟩,
        ⟨⟨true,15976⟩,⟨true,15274⟩⟩, ⟨⟨false,1463⟩,⟨false,2056⟩⟩, ⟨⟨true,491⟩,⟨false,93⟩⟩], [
        ⟨⟨false,13994881292900⟩,⟨false,14008537170845⟩⟩,
        ⟨⟨true,1223631189984⟩,⟨true,1221256100232⟩⟩,
        ⟨⟨false,117358118295⟩,⟨false,117683350035⟩⟩,
        ⟨⟨true,11677092793⟩,⟨true,11635238908⟩⟩, ⟨⟨false,1184362637⟩,⟨false,1189589069⟩⟩,
        ⟨⟨true,123191202⟩,⟨true,122549347⟩⟩, ⟨⟨false,12852296⟩,⟨false,12930647⟩⟩,
        ⟨⟨true,1371314⟩,⟨true,1361406⟩⟩, ⟨⟨false,145267⟩,⟨false,146938⟩⟩,
        ⟨⟨true,16075⟩,⟨true,15366⟩⟩, ⟨⟨false,1473⟩,⟨false,2070⟩⟩, ⟨⟨true,491⟩,⟨false,92⟩⟩,
        ⟨⟨true,185⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14007322825209⟩,⟨false,14020988864781⟩⟩, [
        ⟨⟨false,13948673295993⟩,⟨false,13962361162694⟩⟩,
        ⟨⟨true,1217010064057⟩,⟨true,1214636589091⟩⟩,
        ⟨⟨false,116819314483⟩,⟨false,117143876426⟩⟩,
        ⟨⟨true,11612307346⟩,⟨true,11570576625⟩⟩, ⟨⟨false,1178172350⟩,⟨false,1183380188⟩⟩,
        ⟨⟨true,122493638⟩,⟨true,121854315⟩⟩, ⟨⟨false,12780625⟩,⟨false,12858695⟩⟩,
        ⟨⟨true,1363413⟩,⟨true,1353499⟩⟩, ⟨⟨false,144404⟩,⟨false,146119⟩⟩,
        ⟨⟨true,15992⟩,⟨true,15242⟩⟩, ⟨⟨false,1447⟩,⟨false,2088⟩⟩, ⟨⟨true,507⟩,⟨false,125⟩⟩], [
        ⟨⟨false,14007322825209⟩,⟨false,14020988864781⟩⟩,
        ⟨⟨true,1222822595864⟩,⟨true,1220446083222⟩⟩,
        ⟨⟨false,117410898084⟩,⟨false,117736277729⟩⟩,
        ⟨⟨true,11673632546⟩,⟨true,11631765368⟩⟩, ⟨⟨false,1184590468⟩,⟨false,1189818036⟩⟩,
        ⟨⟨true,123176158⟩,⟨true,122534168⟩⟩, ⟨⟨false,12853273⟩,⟨false,12931678⟩⟩,
        ⟨⟨true,1371271⟩,⟨true,1361315⟩⟩, ⟨⟨false,145251⟩,⟨false,146970⟩⟩,
        ⟨⟨true,16091⟩,⟨true,15334⟩⟩, ⟨⟨false,1457⟩,⟨false,2102⟩⟩, ⟨⟨true,507⟩,⟨false,124⟩⟩,
        ⟨⟨true,201⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14014431243455⟩,⟨false,14028104341608⟩⟩, [
        ⟨⟨false,13955758850171⟩,⟨false,13969453795302⟩⟩,
        ⟨⟨true,1216442633040⟩,⟨true,1214068129871⟩⟩,
        ⟨⟨false,116864887465⟩,⟨false,117189571324⟩⟩,
        ⟨⟨true,11608636552⟩,⟨true,11566892671⟩⟩, ⟨⟨false,1178468877⟩,⟨false,1183678068⟩⟩,
        ⟨⟨true,122469637⟩,⟨true,121830136⟩⟩, ⟨⟨false,12782553⟩,⟨false,12860682⟩⟩,
        ⟨⟨true,1363278⟩,⟨true,1353314⟩⟩, ⟨⟨false,144392⟩,⟨false,146155⟩⟩,
        ⟨⟨true,16008⟩,⟨true,15210⟩⟩, ⟨⟨false,1431⟩,⟨false,2120⟩⟩, ⟨⟨true,523⟩,⟨false,157⟩⟩], [
        ⟨⟨false,14014431243455⟩,⟨false,14028104341608⟩⟩,
        ⟨⟨true,1222253323136⟩,⟨true,1219875782314⟩⟩,
        ⟨⟨false,117456619845⟩,⟨false,117782121540⟩⟩,
        ⟨⟨true,11669949699⟩,⟨true,11628069337⟩⟩, ⟨⟨false,1184887974⟩,⟨false,1190116897⟩⟩,
        ⟨⟨true,123152077⟩,⟨true,122509910⟩⟩, ⟨⟨false,12855210⟩,⟨false,12933671⟩⟩,
        ⟨⟨true,1371134⟩,⟨true,1361130⟩⟩, ⟨⟨false,145239⟩,⟨false,147006⟩⟩,
        ⟨⟨true,16107⟩,⟨true,15302⟩⟩, ⟨⟨false,1441⟩,⟨false,2134⟩⟩, ⟨⟨true,523⟩,⟨false,156⟩⟩,
        ⟨⟨true,217⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14018457935079⟩,⟨false,14032135759495⟩⟩, [
        ⟨⟨false,13959767249565⟩,⟨false,13973466929822⟩⟩,
        ⟨⟨true,1216060824840⟩,⟨true,1213685593121⟩⟩,
        ⟨⟨false,116901330911⟩,⟨false,117226111477⟩⟩,
        ⟨⟨true,11605150892⟩,⟨true,11563394921⟩⟩, ⟨⟨false,1178802951⟩,⟨false,1184013595⟩⟩,
        ⟨⟨true,122437572⟩,⟨true,121797863⟩⟩, ⟨⟨false,12785616⟩,⟨false,12863813⟩⟩,
        ⟨⟨true,1363003⟩,⟨true,1352991⟩⟩, ⟨⟨false,144397⟩,⟨false,146208⟩⟩,
        ⟨⟨true,16024⟩,⟨true,15178⟩⟩, ⟨⟨false,1415⟩,⟨false,2152⟩⟩, ⟨⟨true,539⟩,⟨false,189⟩⟩], [
        ⟨⟨false,14018457935079⟩,⟨false,14032135759495⟩⟩,
        ⟨⟨true,1221869765295⟩,⟨true,1219491495448⟩⟩,
        ⟨⟨false,117493230991⟩,⟨false,117818829569⟩⟩,
        ⟨⟨true,11666447930⟩,⟨true,11624555450⟩⟩, ⟨⟨false,1185223600⟩,⟨false,1190453977⟩⟩,
        ⟨⟨true,123119861⟩,⟨true,122477487⟩⟩, ⟨⟨false,12858289⟩,⟨false,12936816⟩⟩,
        ⟨⟨true,1370859⟩,⟨true,1360806⟩⟩, ⟨⟨false,145244⟩,⟨false,147060⟩⟩,
        ⟨⟨true,16123⟩,⟨true,15270⟩⟩, ⟨⟨false,1425⟩,⟨false,2166⟩⟩, ⟨⟨true,539⟩,⟨false,188⟩⟩,
        ⟨⟨true,233⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14020719453167⟩,⟨false,14034400350955⟩⟩, [
        ⟨⟨false,13962014962267⟩,⟨false,13975717718011⟩⟩,
        ⟨⟨true,1215812458677⟩,⟨true,1213436721898⟩⟩,
        ⟨⟨false,116928817410⟩,⟨false,117253672528⟩⟩,
        ⟨⟨true,11602104276⟩,⟨true,11560337841⟩⟩, ⟨⟨false,1179141153⟩,⟨false,1184353236⟩⟩,
        ⟨⟨true,122399988⟩,⟨true,121760051⟩⟩, ⟨⟨false,12789781⟩,⟨false,12868047⟩⟩,
        ⟨⟨true,1362560⟩,⟨true,1352497⟩⟩, ⟨⟨false,144424⟩,⟨false,146284⟩⟩,
        ⟨⟨true,16040⟩,⟨true,15146⟩⟩, ⟨⟨false,1399⟩,⟨false,2184⟩⟩, ⟨⟨true,555⟩,⟨false,221⟩⟩], [
        ⟨⟨false,14020719453167⟩,⟨false,14034400350955⟩⟩,
        ⟨⟨true,1221619868897⟩,⟨true,1219241093170⟩⟩,
        ⟨⟨false,117520887374⟩,⟨false,117846560710⟩⟩,
        ⟨⟨true,11663382426⟩,⟨true,11621479445⟩⟩, ⟨⟨false,1185563905⟩,⟨false,1190795728⟩⟩,
        ⟨⟨true,123082045⟩,⟨true,122439438⟩⟩, ⟨⟨false,12862479⟩,⟨false,12941079⟩⟩,
        ⟨⟨true,1370413⟩,⟨true,1360308⟩⟩, ⟨⟨false,145272⟩,⟨false,147137⟩⟩,
        ⟨⟨true,16139⟩,⟨true,15238⟩⟩, ⟨⟨false,1409⟩,⟨false,2198⟩⟩, ⟨⟨true,555⟩,⟨false,220⟩⟩,
        ⟨⟨true,249⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,235609634523⟩,⟨false,245426702628⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,235609634523⟩,⟨false,245426702628⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z68B0
