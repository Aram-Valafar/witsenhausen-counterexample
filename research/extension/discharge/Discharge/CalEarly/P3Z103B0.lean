import Discharge.CalEarly.P3Z103D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z103B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z103D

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

private def midA : Iv := ⟨⟨false,22754219319910⟩,⟨false,22756259212245⟩⟩
private def halfA : Iv := ⟨⟨false,4017248142458⟩,⟨false,4017311590393⟩⟩
private def midB : Iv := ⟨⟨false,30771761345392⟩,⟨false,30772813015527⟩⟩
private def halfB : Iv := ⟨⟨false,3999242212889⟩,⟨false,4000293883024⟩⟩
private def midDiff : Iv := ⟨⟨true,8017542025484⟩,⟨true,8016553803279⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142500009275⟩,⟨true,4142441023380⟩⟩,
    ⟨⟨false,132079542251⟩,⟨false,132080473281⟩⟩, ⟨⟨false,1182837954⟩,⟨false,1182928908⟩⟩,
    ⟨⟨true,13610198⟩,⟨true,13610061⟩⟩, ⟨⟨true,1050799⟩,⟨true,1050707⟩⟩,
    ⟨⟨false,10868⟩,⟨false,10873⟩⟩, ⟨⟨false,1370⟩,⟨false,1374⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142444116397⟩,⟨false,4142496951960⟩⟩,
    ⟨⟨false,126855350502⟩,⟨false,126891389187⟩⟩, ⟨⟨false,1364375693⟩,⟨false,1365050480⟩⟩,
    ⟨⟨true,10779042⟩,⟨true,10766011⟩⟩, ⟨⟨true,1141442⟩,⟨true,1140137⟩⟩,
    ⟨⟨false,3643⟩,⟨false,3667⟩⟩, ⟨⟨false,1623⟩,⟨false,1631⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1858894853360⟩,⟨false,1859508548359⟩⟩, [
        ⟨⟨false,1847220357102⟩,⟨false,1847840765232⟩⟩,
        ⟨⟨true,207283330730⟩,⟨true,207107433039⟩⟩,
        ⟨⟨false,23252500327⟩,⟨false,23284422824⟩⟩, ⟨⟨true,2619165390⟩,⟨true,2614181082⟩⟩,
        ⟨⟨false,294298347⟩,⟨false,295019621⟩⟩, ⟨⟨true,33275366⟩,⟨true,33175635⟩⟩,
        ⟨⟨false,3744735⟩,⟨false,3758136⟩⟩, ⟨⟨true,425015⟩,⟨true,423227⟩⟩,
        ⟨⟨false,47881⟩,⟨false,48140⟩⟩, ⟨⟨true,5478⟩,⟨true,5404⟩⟩,
        ⟨⟨false,590⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1858894853360⟩,⟨false,1859508548359⟩⟩,
        ⟨⟨true,208595802063⟩,⟨true,208419958001⟩⟩,
        ⟨⟨false,23400262469⟩,⟨false,23432259343⟩⟩, ⟨⟨true,2635840061⟩,⟨true,2630838138⟩⟩,
        ⟨⟨false,296178552⟩,⟨false,296902873⟩⟩, ⟨⟨true,33488342⟩,⟨true,33388143⟩⟩,
        ⟨⟨false,3768786⟩,⟨false,3782251⟩⟩, ⟨⟨true,427749⟩,⟨true,425951⟩⟩,
        ⟨⟨false,48190⟩,⟨false,48450⟩⟩, ⟨⟨true,5513⟩,⟨true,5439⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3209490914905⟩,⟨false,3210499047215⟩⟩, [
        ⟨⟨false,3191380762330⟩,⟨false,3192400378692⟩⟩,
        ⟨⟨true,338581832505⟩,⟨true,338289658354⟩⟩,
        ⟨⟨false,36078583964⟩,⟨false,36129603778⟩⟩, ⟨⟨true,3878129041⟩,⟨true,3870500355⟩⟩,
        ⟨⟨false,417575597⟩,⟨false,418633963⟩⟩, ⟨⟨true,45434325⟩,⟨true,45293635⟩⟩,
        ⟨⟨false,4937972⟩,⟨false,4956222⟩⟩, ⟨⟨true,543284⟩,⟨true,540912⟩⟩,
        ⟨⟨false,59490⟩,⟨false,59851⟩⟩, ⟨⟨true,6661⟩,⟨true,6530⟩⟩,
        ⟨⟨false,679⟩,⟨false,784⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3209490914905⟩,⟨false,3210499047215⟩⟩,
        ⟨⟨true,340524604825⟩,⟨true,340232562755⟩⟩,
        ⟨⟨false,36288203023⟩,⟨false,36339328484⟩⟩, ⟨⟨true,3900891208⟩,⟨true,3893237925⟩⟩,
        ⟨⟨false,420054550⟩,⟨false,421117046⟩⟩, ⟨⟨true,45706505⟩,⟨true,45565206⟩⟩,
        ⟨⟨false,4967859⟩,⟨false,4986190⟩⟩, ⟨⟨true,546598⟩,⟨true,544211⟩⟩,
        ⟨⟨false,59859⟩,⟨false,60219⟩⟩, ⟨⟨true,6703⟩,⟨true,6573⟩⟩,
        ⟨⟨false,684⟩,⟨false,790⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4182630443385⟩,⟨false,4183885754296⟩⟩, [
        ⟨⟨false,4161161123318⟩,⟨false,4162431117915⟩⟩,
        ⟨⟨true,419149868076⟩,⟨true,418781159739⟩⟩,
        ⟨⟨false,42776442584⟩,⟨false,42838589912⟩⟩, ⟨⟨true,4438212598⟩,⟨true,4429248521⟩⟩,
        ⟨⟨false,464303057⟩,⟨false,465508028⟩⟩, ⟨⟨true,49366897⟩,⟨true,49210893⟩⟩,
        ⟨⟨false,5267132⟩,⟨false,5286956⟩⟩, ⟨⟨true,571178⟩,⟨true,568621⟩⟩,
        ⟨⟨false,61806⟩,⟨false,62229⟩⟩, ⟨⟨true,6887⟩,⟨true,6703⟩⟩,
        ⟨⟨false,672⟩,⟨false,825⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4182630443385⟩,⟨false,4183885754296⟩⟩,
        ⟨⟨true,421372808303⟩,⟨true,421004294168⟩⟩,
        ⟨⟨false,43009497120⟩,⟨false,43071762444⟩⟩, ⟨⟨true,4462941970⟩,⟨true,4453950756⟩⟩,
        ⟨⟨false,466947108⟩,⟨false,468156548⟩⟩, ⟨⟨true,49653028⟩,⟨true,49496365⟩⟩,
        ⟨⟨false,5298192⟩,⟨false,5318101⟩⟩, ⟨⟨true,574591⟩,⟨true,572018⟩⟩,
        ⟨⟨false,62184⟩,⟨false,62606⟩⟩, ⟨⟨true,6929⟩,⟨true,6748⟩⟩,
        ⟨⟨false,677⟩,⟨false,832⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4877980875356⟩,⟨false,4879386383854⟩⟩, [
        ⟨⟨false,4854881132836⟩,⟨false,4856303342880⟩⟩,
        ⟨⟨true,466605766463⟩,⟨true,466186765218⟩⟩,
        ⟨⟨false,46028257335⟩,⟨false,46096673638⟩⟩, ⟨⟨true,4662737602⟩,⟨true,4653142010⟩⟩,
        ⟨⟨false,479774786⟩,⟨false,481037646⟩⟩, ⟨⟨true,50444879⟩,⟨true,50283819⟩⟩,
        ⟨⟨false,5341777⟩,⟨false,5362058⟩⟩, ⟨⟨true,576447⟩,⟨true,573812⟩⟩,
        ⟨⟨false,62147⟩,⟨false,62622⟩⟩, ⟨⟨true,6936⟩,⟨true,6704⟩⟩,
        ⟨⟨false,656⟩,⟨false,857⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4877980875356⟩,⟨false,4879386383854⟩⟩,
        ⟨⟨true,468940926693⟩,⟨true,468522157801⟩⟩,
        ⟨⟨false,46269069302⟩,⟨false,46337608123⟩⟩, ⟨⟨true,4688005765⟩,⟨true,4678382218⟩⟩,
        ⟨⟨false,482456276⟩,⟨false,483723695⟩⟩, ⟨⟨true,50733635⟩,⟨true,50571907⟩⟩,
        ⟨⟨false,5373021⟩,⟨false,5393388⟩⟩, ⟨⟨true,579871⟩,⟨true,577223⟩⟩,
        ⟨⟨false,62527⟩,⟨false,63000⟩⟩, ⟨⟨true,6978⟩,⟨true,6749⟩⟩,
        ⟨⟨false,661⟩,⟨false,864⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5370713505359⟩,⟨false,5372206745624⟩⟩, [
        ⟨⟨false,5346900574822⟩,⟨false,5348411696151⟩⟩,
        ⟨⟨true,493011787760⟩,⟨true,492559721778⟩⟩,
        ⟨⟨false,47450715323⟩,⟨false,47522496536⟩⟩, ⟨⟨true,4740196699⟩,⟨true,4730329653⟩⟩,
        ⟨⟨false,483987776⟩,⟨false,485270498⟩⟩, ⟨⟨true,50677512⟩,⟨true,50515045⟩⟩,
        ⟨⟨false,5354520⟩,⟨false,5374926⟩⟩, ⟨⟨true,577184⟩,⟨true,574495⟩⟩,
        ⟨⟨false,62162⟩,⟨false,62685⟩⟩, ⟨⟨true,6968⟩,⟨true,6688⟩⟩,
        ⟨⟨false,640⟩,⟨false,889⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5370713505359⟩,⟨false,5372206745624⟩⟩,
        ⟨⟨true,495385629160⟩,⟨true,494933814482⟩⟩,
        ⟨⟨false,47693639595⟩,⟨false,47765544830⟩⟩, ⟨⟨true,4765581032⟩,⟨true,4755685794⟩⟩,
        ⟨⟨false,486675662⟩,⟨false,487962965⟩⟩, ⟨⟨true,50966626⟩,⟨true,50803487⟩⟩,
        ⟨⟨false,5385783⟩,⟨false,5406277⟩⟩, ⟨⟨true,580608⟩,⟨true,577908⟩⟩,
        ⟨⟨false,62542⟩,⟨false,63063⟩⟩, ⟨⟨true,7010⟩,⟨true,6733⟩⟩,
        ⟨⟨false,645⟩,⟨false,896⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5716969974916⟩,⟨false,5718511742102⟩⟩, [
        ⟨⟨false,5692892665365⟩,⟨false,5694452932551⟩⟩,
        ⟨⟨true,506457537796⟩,⟨true,505983662122⟩⟩,
        ⟨⟨false,47977807732⟩,⟨false,48051260859⟩⟩, ⟨⟨true,4761229932⟩,⟨true,4751262712⟩⟩,
        ⟨⟨false,484828028⟩,⟨false,486116212⟩⟩, ⟨⟨true,50711872⟩,⟨true,50549093⟩⟩,
        ⟨⟨false,5355892⟩,⟨false,5376357⟩⟩, ⟨⟨true,577267⟩,⟨true,574528⟩⟩,
        ⟨⟨false,62146⟩,⟨false,62717⟩⟩, ⟨⟨true,7000⟩,⟨true,6672⟩⟩,
        ⟨⟨false,624⟩,⟨false,921⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5716969974916⟩,⟨false,5718511742102⟩⟩,
        ⟨⟨true,508841871406⟩,⟨true,508368254272⟩⟩,
        ⟨⟨false,48221153452⟩,⟨false,48294731036⟩⟩, ⟨⟨true,4786631400⟩,⟨true,4776635936⟩⟩,
        ⟨⟨false,487516615⟩,⟨false,488809380⟩⟩, ⟨⟨true,51001014⟩,⟨true,50837567⟩⟩,
        ⟨⟨false,5387157⟩,⟨false,5407709⟩⟩, ⟨⟨true,580691⟩,⟨true,577941⟩⟩,
        ⟨⟨false,62526⟩,⟨false,63095⟩⟩, ⟨⟨true,7042⟩,⟨true,6717⟩⟩,
        ⟨⟨false,629⟩,⟨false,928⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5958273378697⟩,⟨false,5959839828897⟩⟩, [
        ⟨⟨false,5934124490392⟩,⟨false,5935709707917⟩⟩,
        ⟨⟨true,512243882223⟩,⟨true,511755531987⟩⟩,
        ⟨⟨false,48120316330⟩,⟨false,48194485352⟩⟩, ⟨⟨true,4764875812⟩,⟨true,4754880879⟩⟩,
        ⟨⟨false,484922120⟩,⟨false,486211317⟩⟩, ⟨⟨true,50714423⟩,⟨true,50551570⟩⟩,
        ⟨⟨false,5355935⟩,⟨false,5376449⟩⟩, ⟨⟨true,577299⟩,⟨true,574512⟩⟩,
        ⟨⟨false,62130⟩,⟨false,62749⟩⟩, ⟨⟨true,7032⟩,⟨true,6656⟩⟩,
        ⟨⟨false,608⟩,⟨false,953⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5958273378697⟩,⟨false,5959839828897⟩⟩,
        ⟨⟨true,514630031308⟩,⟨true,514141941303⟩⟩,
        ⟨⟨false,48363709312⟩,⟨false,48438002884⟩⟩, ⟨⟨true,4790278543⟩,⟨true,4780255358⟩⟩,
        ⟨⟨false,487610740⟩,⟨false,488904517⟩⟩, ⟨⟨true,51003566⟩,⟨true,50840044⟩⟩,
        ⟨⟨false,5387200⟩,⟨false,5407801⟩⟩, ⟨⟨true,580723⟩,⟨true,577925⟩⟩,
        ⟨⟨false,62510⟩,⟨false,63127⟩⟩, ⟨⟨true,7074⟩,⟨true,6701⟩⟩,
        ⟨⟨false,613⟩,⟨false,960⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6125039557125⟩,⟨false,6126616760511⟩⟩, [
        ⟨⟨false,6100882316555⟩,⟨false,6102478350647⟩⟩,
        ⟨⟨true,513752173281⟩,⟨true,513254132698⟩⟩,
        ⟨⟨false,48136857158⟩,⟨false,48211225544⟩⟩, ⟨⟨true,4765081553⟩,⟨true,4755082982⟩⟩,
        ⟨⟨false,484924720⟩,⟨false,486214015⟩⟩, ⟨⟨true,50714486⟩,⟨true,50551585⟩⟩,
        ⟨⟨false,5355919⟩,⟨false,5376481⟩⟩, ⟨⟨true,577331⟩,⟨true,574496⟩⟩,
        ⟨⟨false,62114⟩,⟨false,62781⟩⟩, ⟨⟨true,7064⟩,⟨true,6640⟩⟩,
        ⟨⟨false,592⟩,⟨false,985⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6125039557125⟩,⟨false,6126616760511⟩⟩,
        ⟨⟨true,516138424312⟩,⟨true,515640644001⟩⟩,
        ⟨⟨false,48380251459⟩,⟨false,48454744405⟩⟩, ⟨⟨true,4790484302⟩,⟨true,4780457479⟩⟩,
        ⟨⟨false,487613340⟩,⟨false,488907215⟩⟩, ⟨⟨true,51003629⟩,⟨true,50840059⟩⟩,
        ⟨⟨false,5387184⟩,⟨false,5407833⟩⟩, ⟨⟨true,580755⟩,⟨true,577909⟩⟩,
        ⟨⟨false,62494⟩,⟨false,63159⟩⟩, ⟨⟨true,7106⟩,⟨true,6685⟩⟩,
        ⟨⟨false,597⟩,⟨false,992⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6239333538977⟩,⟨false,6240918069386⟩⟩, [
        ⟨⟨false,6215173163683⟩,⟨false,6216776556561⟩⟩,
        ⟨⟨true,513070582921⟩,⟨true,512565973828⟩⟩,
        ⟨⟨false,48143050825⟩,⟨false,48217506937⟩⟩, ⟨⟨true,4765018027⟩,⟨true,4755018132⟩⟩,
        ⟨⟨false,484925400⟩,⟨false,486214755⟩⟩, ⟨⟨true,50714499⟩,⟨true,50551550⟩⟩,
        ⟨⟨false,5355903⟩,⟨false,5376513⟩⟩, ⟨⟨true,577348⟩,⟨true,574465⟩⟩,
        ⟨⟨false,62098⟩,⟨false,62813⟩⟩, ⟨⟨true,7081⟩,⟨true,6609⟩⟩,
        ⟨⟨false,576⟩,⟨false,1017⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6239333538977⟩,⟨false,6240918069386⟩⟩,
        ⟨⟨true,515456801713⟩,⟨true,514952453186⟩⟩,
        ⟨⟨false,48386445476⟩,⟨false,48461026154⟩⟩, ⟨⟨true,4790420772⟩,⟨true,4780392625⟩⟩,
        ⟨⟨false,487614020⟩,⟨false,488907955⟩⟩, ⟨⟨true,51003642⟩,⟨true,50840024⟩⟩,
        ⟨⟨false,5387168⟩,⟨false,5407865⟩⟩, ⟨⟨true,580772⟩,⟨true,577878⟩⟩,
        ⟨⟨false,62478⟩,⟨false,63191⟩⟩, ⟨⟨true,7123⟩,⟨true,6654⟩⟩,
        ⟨⟨false,581⟩,⟨false,1024⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6317013407942⟩,⟨false,6318606198716⟩⟩, [
        ⟨⟨false,6292835020851⟩,⟨false,6294446761174⟩⟩,
        ⟨⟨true,511436654576⟩,⟨true,510927531938⟩⟩,
        ⟨⟨false,48178891922⟩,⟨false,48253529206⟩⟩, ⟨⟨true,4764201725⟩,⟨true,4754195526⟩⟩,
        ⟨⟨false,484944603⟩,⟨false,486234183⟩⟩, ⟨⟨true,50714057⟩,⟨true,50551057⟩⟩,
        ⟨⟨false,5355893⟩,⟨false,5376551⟩⟩, ⟨⟨true,577364⟩,⟨true,574433⟩⟩,
        ⟨⟨false,62082⟩,⟨false,62845⟩⟩, ⟨⟨true,7097⟩,⟨true,6577⟩⟩,
        ⟨⟨false,560⟩,⟨false,1049⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6317013407942⟩,⟨false,6318606198716⟩⟩,
        ⟨⟨true,513822463014⟩,⟨true,513313602080⟩⟩,
        ⟨⟨false,48422296228⟩,⟨false,48497058088⟩⟩, ⟨⟨true,4789604235⟩,⟨true,4779569783⟩⟩,
        ⟨⟨false,487633227⟩,⟨false,488927390⟩⟩, ⟨⟨true,51003200⟩,⟨true,50839531⟩⟩,
        ⟨⟨false,5387158⟩,⟨false,5407903⟩⟩, ⟨⟨true,580788⟩,⟨true,577846⟩⟩,
        ⟨⟨false,62462⟩,⟨false,63223⟩⟩, ⟨⟨true,7139⟩,⟨true,6622⟩⟩,
        ⟨⟨false,565⟩,⟨false,1056⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6369370138961⟩,⟨false,6370970724740⟩⟩, [
        ⟨⟨false,6345156892098⟩,⟨false,6346776528282⟩⟩,
        ⟨⟨true,509543601460⟩,⟨true,509031342592⟩⟩,
        ⟨⟨false,48248378115⟩,⟨false,48323231460⟩⟩, ⟨⟨true,4761615194⟩,⟨true,4751597195⟩⟩,
        ⟨⟨false,485042162⟩,⟨false,486332374⟩⟩, ⟨⟨true,50710351⟩,⟨true,50547277⟩⟩,
        ⟨⟨false,5356014⟩,⟨false,5376720⟩⟩, ⟨⟨true,577380⟩,⟨true,574401⟩⟩,
        ⟨⟨false,62066⟩,⟨false,62877⟩⟩, ⟨⟨true,7113⟩,⟨true,6545⟩⟩,
        ⟨⟨false,544⟩,⟨false,1081⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6369370138961⟩,⟨false,6370970724740⟩⟩,
        ⟨⟨true,511928112293⟩,⟨true,511416116979⟩⟩,
        ⟨⟨false,48491831381⟩,⟨false,48566809294⟩⟩, ⟨⟨true,4787015832⟩,⟨true,4776969580⟩⟩,
        ⟨⟨false,487730856⟩,⟨false,489025655⟩⟩, ⟨⟨true,50999493⟩,⟨true,50835747⟩⟩,
        ⟨⟨false,5387279⟩,⟨false,5408072⟩⟩, ⟨⟨true,580804⟩,⟨true,577814⟩⟩,
        ⟨⟨false,62446⟩,⟨false,63255⟩⟩, ⟨⟨true,7155⟩,⟨true,6590⟩⟩,
        ⟨⟨false,549⟩,⟨false,1088⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6404365902870⟩,⟨false,6405973198691⟩⟩, [
        ⟨⟨false,6380106044148⟩,⟨false,6381732483394⟩⟩,
        ⟨⟨true,507747609863⟩,⟨true,507233150638⟩⟩,
        ⟨⟨false,48341338647⟩,⟨false,48416404790⟩⟩, ⟨⟨true,4756768897⟩,⟨true,4746734929⟩⟩,
        ⟨⟨false,485296573⟩,⟨false,486587920⟩⟩, ⟨⟨true,50696925⟩,⟨true,50533733⟩⟩,
        ⟨⟨false,5356707⟩,⟨false,5377465⟩⟩, ⟨⟨true,577365⟩,⟨true,574338⟩⟩,
        ⟨⟨false,62050⟩,⟨false,62909⟩⟩, ⟨⟨true,7129⟩,⟨true,6513⟩⟩,
        ⟨⟨false,528⟩,⟨false,1113⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6404365902870⟩,⟨false,6405973198691⟩⟩,
        ⟨⟨true,510129690794⟩,⟨true,509615497282⟩⟩,
        ⟨⟨false,48584919489⟩,⟨false,48660110204⟩⟩, ⟨⟨true,4782162793⟩,⟨true,4772100563⟩⟩,
        ⟨⟨false,487985624⟩,⟨false,489281561⟩⟩, ⟨⟨true,50986047⟩,⟨true,50822183⟩⟩,
        ⟨⟨false,5387973⟩,⟨false,5408817⟩⟩, ⟨⟨true,580789⟩,⟨true,577751⟩⟩,
        ⟨⟨false,62430⟩,⟨false,63287⟩⟩, ⟨⟨true,7171⟩,⟨true,6558⟩⟩,
        ⟨⟨false,533⟩,⟨false,1120⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6427563198056⟩,⟨false,6429175943088⟩⟩, [
        ⟨⟨false,6403251546649⟩,⟨false,6404883511301⟩⟩,
        ⟨⟨true,506204692121⟩,⟨true,505688677760⟩⟩,
        ⟨⟨false,48444634991⟩,⟨false,48519891730⟩⟩, ⟨⟨true,4749823312⟩,⟨true,4739770948⟩⟩,
        ⟨⟨false,485765582⟩,⟨false,487058572⟩⟩, ⟨⟨true,50665144⟩,⟨true,50501768⟩⟩,
        ⟨⟨false,5358849⟩,⟨false,5379664⟩⟩, ⟨⟨true,577242⟩,⟨true,574166⟩⟩,
        ⟨⟨false,62036⟩,⟨false,62943⟩⟩, ⟨⟨true,7145⟩,⟨true,6481⟩⟩,
        ⟨⟨false,512⟩,⟨false,1145⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6427563198056⟩,⟨false,6429175943088⟩⟩,
        ⟨⟨true,508583290634⟩,⟨true,508067544067⟩⟩,
        ⟨⟨false,48688450999⟩,⟨false,48763832349⟩⟩, ⟨⟨true,4775201256⟩,⟨true,4765120620⟩⟩,
        ⟨⟨false,488455717⟩,⟨false,489753301⟩⟩, ⟨⟨true,50954191⟩,⟨true,50790144⟩⟩,
        ⟨⟨false,5390120⟩,⟨false,5411024⟩⟩, ⟨⟨true,580666⟩,⟨true,577578⟩⟩,
        ⟨⟨false,62416⟩,⟨false,63321⟩⟩, ⟨⟨true,7187⟩,⟨true,6526⟩⟩,
        ⟨⟨false,517⟩,⟨false,1152⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6442812084653⟩,⟨false,6444429074798⟩⟩, [
        ⟨⟨false,6418449038211⟩,⟨false,6420085305504⟩⟩,
        ⟨⟨true,504958517833⟩,⟨true,504441388217⟩⟩,
        ⟨⟨false,48547111603⟩,⟨false,48622529821⟩⟩, ⟨⟨true,4741371943⟩,⟨true,4731300624⟩⟩,
        ⟨⟨false,486464577⟩,⟨false,487759612⟩⟩, ⟨⟨true,50607188⟩,⟨true,50443562⟩⟩,
        ⟨⟨false,5363647⟩,⟨false,5384530⟩⟩, ⟨⟨true,576864⟩,⟨true,573738⟩⟩,
        ⟨⟨false,62046⟩,⟨false,63001⟩⟩, ⟨⟨true,7161⟩,⟨true,6449⟩⟩,
        ⟨⟨false,496⟩,⟨false,1177⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6442812084653⟩,⟨false,6444429074798⟩⟩,
        ⟨⟨true,507332877679⟩,⟨true,506816017812⟩⟩,
        ⟨⟨false,48791278180⟩,⟨false,48866821098⟩⟩, ⟨⟨true,4766720809⟩,⟨true,4756621194⟩⟩,
        ⟨⟨false,489157131⟩,⟨false,490456764⟩⟩, ⟨⟨true,50896031⟩,⟨true,50731736⟩⟩,
        ⟨⟨false,5394935⟩,⟨false,5415906⟩⟩, ⟨⟨true,580287⟩,⟨true,577149⟩⟩,
        ⟨⟨false,62426⟩,⟨false,63379⟩⟩, ⟨⟨true,7203⟩,⟨true,6494⟩⟩,
        ⟨⟨false,501⟩,⟨false,1184⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6452752804498⟩,⟨false,6454372997368⟩⟩, [
        ⟨⟨false,6428342568328⟩,⟨false,6429982079037⟩⟩,
        ⟨⟨true,503994901025⟩,⟨true,503476958962⟩⟩,
        ⟨⟨false,48641158451⟩,⟨false,48716708543⟩⟩, ⟨⟨true,4732174265⟩,⟨true,4722084784⟩⟩,
        ⟨⟨false,487365955⟩,⟨false,488663288⟩⟩, ⟨⟨true,50518691⟩,⟨true,50354748⟩⟩,
        ⟨⟨false,5372336⟩,⟨false,5393298⟩⟩, ⟨⟨true,576031⟩,⟨true,572853⟩⟩,
        ⟨⟨false,62107⟩,⟨false,63110⟩⟩, ⟨⟨true,7177⟩,⟨true,6417⟩⟩,
        ⟨⟨false,480⟩,⟨false,1209⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6452752804498⟩,⟨false,6454372997368⟩⟩,
        ⟨⟨true,506364645667⟩,⟨true,505846974805⟩⟩,
        ⟨⟨false,48885777319⟩,⟨false,48961452238⟩⟩, ⟨⟨true,4757478714⟩,⟨true,4747360900⟩⟩,
        ⟨⟨false,490062882⟩,⟨false,491364815⟩⟩, ⟨⟨true,50807103⟩,⟨true,50642489⟩⟩,
        ⟨⟨false,5403665⟩,⟨false,5424716⟩⟩, ⟨⟨true,579449⟩,⟨true,576256⟩⟩,
        ⟨⟨false,62487⟩,⟨false,63488⟩⟩, ⟨⟨true,7219⟩,⟨true,6462⟩⟩,
        ⟨⟨false,485⟩,⟨false,1216⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6459179333137⟩,⟨false,6460801879978⟩⟩, [
        ⟨⟨false,6434728194440⟩,⟨false,6436370086196⟩⟩,
        ⟨⟨true,503274210438⟩,⟨true,502755678871⟩⟩,
        ⟨⟨false,48722621775⟩,⟨false,48798276629⟩⟩, ⟨⟨true,4722951902⟩,⟨true,4712845942⟩⟩,
        ⟨⟨false,488411615⟩,⟨false,489711364⟩⟩, ⟨⟨true,50399964⟩,⟨true,50235651⟩⟩,
        ⟨⟨false,5385819⟩,⟨false,5406871⟩⟩, ⟨⟨true,574515⟩,⟨true,571284⟩⟩,
        ⟨⟨false,62257⟩,⟨false,63312⟩⟩, ⟨⟨true,7181⟩,⟨true,6373⟩⟩,
        ⟨⟨false,464⟩,⟨false,1241⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6459179333137⟩,⟨false,6460801879978⟩⟩,
        ⟨⟨true,505639324435⟩,⟨true,505121064968⟩⟩,
        ⟨⟨false,48967765689⟩,⟨false,49043545535⟩⟩, ⟨⟨true,4748196726⟩,⟨true,4738062386⟩⟩,
        ⟨⟨false,491115326⟩,⟨false,492419681⟩⟩, ⟨⟨true,50687603⟩,⟨true,50522619⟩⟩,
        ⟨⟨false,5417236⟩,⟨false,5438379⟩⟩, ⟨⟨true,577926⟩,⟨true,574676⟩⟩,
        ⟨⟨false,62641⟩,⟨false,63690⟩⟩, ⟨⟨true,7223⟩,⟨true,6418⟩⟩,
        ⟨⟨false,469⟩,⟨false,1248⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4993086605821⟩,⟨false,4999098579181⟩⟩, [
        ⟨⟨false,4964118528898⟩,⟨false,4970135722620⟩⟩,
        ⟨⟨true,535809876314⟩,⟨true,534745811594⟩⟩,
        ⟨⟨false,57681699177⟩,⟨false,57841948767⟩⟩, ⟨⟨true,6252577892⟩,⟨true,6230290750⟩⟩,
        ⟨⟨false,673831879⟩,⟨false,676788087⟩⟩, ⟨⟨true,73352747⟩,⟨true,72972672⟩⟩,
        ⟨⟨false,7912715⟩,⟨false,7960540⟩⟩, ⟨⟨true,865024⟩,⟨true,859077⟩⟩,
        ⟨⟨false,93371⟩,⟨false,94131⟩⟩, ⟨⟨true,10276⟩,⟨true,10142⟩⟩,
        ⟨⟨false,1080⟩,⟨false,1145⟩⟩, ⟨⟨true,149⟩,⟨true,94⟩⟩], [
        ⟨⟨false,4993086605821⟩,⟨false,4999098579181⟩⟩,
        ⟨⟨true,538940717900⟩,⟨true,537874722262⟩⟩,
        ⟨⟨false,58020106429⟩,⟨false,58180838252⟩⟩, ⟨⟨true,6289308234⟩,⟨true,6266938872⟩⟩,
        ⟨⟨false,677805819⟩,⟨false,680774236⟩⟩, ⟨⟨true,73785895⟩,⟨true,73404129⟩⟩,
        ⟨⟨false,7959618⟩,⟨false,8007665⟩⟩, ⟨⟨true,870162⟩,⟨true,864177⟩⟩,
        ⟨⟨false,93927⟩,⟨false,94693⟩⟩, ⟨⟨true,10336⟩,⟨true,10204⟩⟩,
        ⟨⟨false,1088⟩,⟨false,1151⟩⟩, ⟨⟨true,149⟩,⟨true,94⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8174348325684⟩,⟨false,8183717205886⟩⟩, [
        ⟨⟨false,8131349600248⟩,⟨false,8140729832783⟩⟩,
        ⟨⟨true,833662374260⟩,⟨true,832030863823⟩⟩,
        ⟨⟨false,85635824033⟩,⟨false,85873491539⟩⟩, ⟨⟨true,8895403041⟩,⟨true,8863520130⟩⟩,
        ⟨⟨false,922311291⟩,⟨false,926393845⟩⟩, ⟨⟨true,96968044⟩,⟨true,96460262⟩⟩,
        ⟨⟨false,10136622⟩,⟨false,10198610⟩⟩, ⟨⟨true,1077500⟩,⟨true,1069979⟩⟩,
        ⟨⟨false,113391⟩,⟨false,114350⟩⟩, ⟨⟨true,12225⟩,⟨true,12024⟩⟩,
        ⟨⟨false,1236⟩,⟨false,1356⟩⟩, ⟨⟨true,193⟩,⟨true,85⟩⟩], [
        ⟨⟨false,8174348325684⟩,⟨false,8183717205886⟩⟩,
        ⟨⟨true,838115464097⟩,⟨true,836481446393⟩⟩,
        ⟨⟨false,86098949117⟩,⟨false,86337263847⟩⟩, ⟨⟨true,8943948678⟩,⟨true,8911957338⟩⟩,
        ⟨⟨false,927401490⟩,⟨false,931499753⟩⟩, ⟨⟨true,97507493⟩,⟨true,96997586⟩⟩,
        ⟨⟨false,10193580⟩,⟨false,10255841⟩⟩, ⟨⟨true,1083600⟩,⟨true,1076037⟩⟩,
        ⟨⟨false,114039⟩,⟨false,115004⟩⟩, ⟨⟨true,12294⟩,⟨true,12096⟩⟩,
        ⟨⟨false,1245⟩,⟨false,1362⟩⟩, ⟨⟨true,193⟩,⟨true,85⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10184552393462⟩,⟨false,10195743387595⟩⟩, [
        ⟨⟨false,10135116026968⟩,⟨false,10146323101932⟩⟩,
        ⟨⟨true,994107519211⟩,⟨true,992179032620⟩⟩,
        ⟨⟨false,98467504785⟩,⟨false,98741300414⟩⟩, ⟨⟨true,9929973168⟩,⟨true,9894178467⟩⟩,
        ⟨⟨false,1005295522⟩,⟨false,1009775952⟩⟩, ⟨⟨true,103704353⟩,⟨true,103157610⟩⟩,
        ⟨⟨false,10678379⟩,⟨false,10744107⟩⟩, ⟨⟨true,1121787⟩,⟨true,1113887⟩⟩,
        ⟨⟨false,116936⟩,⟨false,117975⟩⟩, ⟨⟨true,12542⟩,⟨true,12289⟩⟩,
        ⟨⟨false,1234⟩,⟨false,1405⟩⟩, ⟨⟨true,225⟩,⟨true,69⟩⟩], [
        ⟨⟨false,10184552393462⟩,⟨false,10195743387595⟩⟩,
        ⟨⟨true,999077819145⟩,⟨true,997146698782⟩⟩,
        ⟨⟨false,98972263528⟩,⟨false,99246758096⟩⟩, ⟨⟨true,9981886519⟩,⟨true,9945975805⟩⟩,
        ⟨⟨false,1010657534⟩,⟨false,1015154568⟩⟩, ⟨⟨true,104265934⟩,⟨true,103716974⟩⟩,
        ⟨⟨false,10737123⟩,⟨false,10803140⟩⟩, ⟨⟨true,1128035⟩,⟨true,1120093⟩⟩,
        ⟨⟨false,117597⟩,⟨false,118639⟩⟩, ⟨⟨true,12612⟩,⟨true,12361⟩⟩,
        ⟨⟨false,1243⟩,⟨false,1411⟩⟩, ⟨⟨true,225⟩,⟨true,69⟩⟩, ⟨⟨true,45⟩,⟨false,104⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11444322624783⟩,⟨false,11456468170960⟩⟩, [
        ⟨⟨false,11392137588073⟩,⟨false,11404302249336⟩⟩,
        ⟨⟨true,1077104153174⟩,⟨true,1075022676193⟩⟩,
        ⟨⟨false,103947629252⟩,⟨false,104237634440⟩⟩,
        ⟨⟨true,10295296253⟩,⟨true,10258011438⟩⟩, ⟨⟨false,1029536697⟩,⟨false,1034144670⟩⟩,
        ⟨⟨true,105335520⟩,⟨true,104778289⟩⟩, ⟨⟨false,10787079⟩,⟨false,10853672⟩⟩,
        ⟨⟨true,1129188⟩,⟨true,1121185⟩⟩, ⟨⟨false,117405⟩,⟨false,118498⟩⟩,
        ⟨⟨true,12600⟩,⟨true,12297⟩⟩, ⟨⟨false,1218⟩,⟨false,1437⟩⟩, ⟨⟨true,257⟩,⟨true,53⟩⟩], [
        ⟨⟨false,11444322624783⟩,⟨false,11456468170960⟩⟩,
        ⟨⟨true,1082256948396⟩,⟨true,1080172831255⟩⟩,
        ⟨⟨false,104464546796⟩,⟨false,104755265502⟩⟩,
        ⟨⟨true,10348024453⟩,⟨true,10310621679⟩⟩, ⟨⟨false,1034953240⟩,⟨false,1039578009⟩⟩,
        ⟨⟨true,105900788⟩,⟨true,105341320⟩⟩, ⟨⟨false,10846073⟩,⟨false,10912955⟩⟩,
        ⟨⟨true,1135453⟩,⟨true,1127405⟩⟩, ⟨⟨false,118067⟩,⟨false,119164⟩⟩,
        ⟨⟨true,12670⟩,⟨true,12369⟩⟩, ⟨⟨false,1227⟩,⟨false,1443⟩⟩, ⟨⟨true,257⟩,⟨true,53⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12227306793719⟩,⟨false,12239929234319⟩⟩, [
        ⟨⟨false,12174062754574⟩,⟨false,12186705993623⟩⟩,
        ⟨⟨true,1117690698074⟩,⟨true,1115531526111⟩⟩,
        ⟨⟨false,106059042180⟩,⟨false,106355938607⟩⟩,
        ⟨⟨true,10406512289⟩,⟨true,10368712691⟩⟩, ⟨⟨false,1035373708⟩,⟨false,1040017186⟩⟩,
        ⟨⟨true,105647316⟩,⟨true,105087720⟩⟩, ⟨⟨false,10803551⟩,⟨false,10870328⟩⟩,
        ⟨⟨true,1130102⟩,⟨true,1122044⟩⟩, ⟨⟨false,117428⟩,⟨false,118569⟩⟩,
        ⟨⟨true,12632⟩,⟨true,12281⟩⟩, ⟨⟨false,1202⟩,⟨false,1469⟩⟩, ⟨⟨true,289⟩,⟨true,37⟩⟩], [
        ⟨⟨false,12227306793719⟩,⟨false,12239929234319⟩⟩,
        ⟨⟨true,1122899005891⟩,⟨true,1120737204678⟩⟩,
        ⟨⟨false,106578887359⟩,⟨false,106876500917⟩⟩,
        ⟨⟨true,10459396113⟩,⟨true,10421478145⟩⟩, ⟨⟨false,1040798522⟩,⟨false,1045458830⟩⟩,
        ⟨⟨true,106213029⟩,⟨true,105651193⟩⟩, ⟨⟨false,10862571⟩,⟨false,10929633⟩⟩,
        ⟨⟨true,1136371⟩,⟨true,1128265⟩⟩, ⟨⟨false,118090⟩,⟨false,119236⟩⟩,
        ⟨⟨true,12702⟩,⟨true,12353⟩⟩, ⟨⟨false,1211⟩,⟨false,1475⟩⟩, ⟨⟨true,289⟩,⟨true,37⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12709948741696⟩,⟨false,12722793435771⟩⟩, [
        ⟨⟨false,12656358050753⟩,⟨false,12669224344971⟩⟩,
        ⟨⟨true,1135878320499⟩,⟨true,1133679999088⟩⟩,
        ⟨⟨false,106749931247⟩,⟨false,107049534997⟩⟩,
        ⟨⟨true,10433257270⟩,⟨true,10395304813⟩⟩, ⟨⟨false,1036407808⟩,⟨false,1041059226⟩⟩,
        ⟨⟨true,105688321⟩,⟨true,105128305⟩⟩, ⟨⟨false,10805136⟩,⟨false,10871977⟩⟩,
        ⟨⟨true,1130190⟩,⟨true,1122084⟩⟩, ⟨⟨false,117412⟩,⟨false,118601⟩⟩,
        ⟨⟨true,12664⟩,⟨true,12265⟩⟩, ⟨⟨false,1186⟩,⟨false,1501⟩⟩, ⟨⟨true,321⟩,⟨true,21⟩⟩], [
        ⟨⟨false,12709948741696⟩,⟨false,12722793435771⟩⟩,
        ⟨⟨true,1141099964612⟩,⟨true,1138899020037⟩⟩,
        ⟨⟨false,107270295283⟩,⟨false,107570616923⟩⟩,
        ⟨⟨true,10486161536⟩,⟨true,10448090636⟩⟩, ⟨⟨false,1041833429⟩,⟨false,1046501682⟩⟩,
        ⟨⟨true,106254069⟩,⟨true,105691810⟩⟩, ⟨⟨false,10864157⟩,⟨false,10931284⟩⟩,
        ⟨⟨true,1136459⟩,⟨true,1128305⟩⟩, ⟨⟨false,118074⟩,⟨false,119268⟩⟩,
        ⟨⟨true,12734⟩,⟨true,12337⟩⟩, ⟨⟨false,1195⟩,⟨false,1507⟩⟩, ⟨⟨true,321⟩,⟨true,21⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13005006876428⟩,⟨false,13017943623019⟩⟩, [
        ⟨⟨false,12951332750151⟩,⟨false,12964291401192⟩⟩,
        ⟨⟨true,1142792721909⟩,⟨true,1140574588302⟩⟩,
        ⟨⟨false,106916010364⟩,⟨false,107216536458⟩⟩,
        ⟨⟨true,10437400283⟩,⟨true,10399413469⟩⟩, ⟨⟨false,1036511803⟩,⟨false,1041164429⟩⟩,
        ⟨⟨true,105691064⟩,⟨true,105130970⟩⟩, ⟨⟨false,10805182⟩,⟨false,10872071⟩⟩,
        ⟨⟨true,1130222⟩,⟨true,1122068⟩⟩, ⟨⟨false,117396⟩,⟨false,118633⟩⟩,
        ⟨⟨true,12696⟩,⟨true,12249⟩⟩, ⟨⟨false,1170⟩,⟨false,1533⟩⟩, ⟨⟨true,353⟩,⟨true,5⟩⟩], [
        ⟨⟨false,13005006876428⟩,⟨false,13017943623019⟩⟩,
        ⟨⟨true,1148016428537⟩,⟨true,1145795673228⟩⟩,
        ⟨⟨false,107436426646⟩,⟨false,107737670754⟩⟩,
        ⟨⟨true,10490305905⟩,⟨true,10452200641⟩⟩, ⟨⟨false,1041937460⟩,⟨false,1046606920⟩⟩,
        ⟨⟨true,106256813⟩,⟨true,105694477⟩⟩, ⟨⟨false,10864203⟩,⟨false,10931378⟩⟩,
        ⟨⟨true,1136491⟩,⟨true,1128289⟩⟩, ⟨⟨false,118058⟩,⟨false,119300⟩⟩,
        ⟨⟨true,12766⟩,⟨true,12321⟩⟩, ⟨⟨false,1179⟩,⟨false,1539⟩⟩, ⟨⟨true,353⟩,⟨true,5⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13183902848565⟩,⟨false,13196868850944⟩⟩, [
        ⟨⟨false,13130219819218⟩,⟨false,13143207789045⟩⟩,
        ⟨⟨true,1144419990376⟩,⟨true,1142191594207⟩⟩,
        ⟨⟨false,106933647255⟩,⟨false,107234384558⟩⟩,
        ⟨⟨true,10437615868⟩,⟨true,10399625249⟩⟩, ⟨⟨false,1036514473⟩,⟨false,1041167200⟩⟩,
        ⟨⟨true,105691127⟩,⟨true,105130985⟩⟩, ⟨⟨false,10805166⟩,⟨false,10872103⟩⟩,
        ⟨⟨true,1130254⟩,⟨true,1122052⟩⟩, ⟨⟨false,117380⟩,⟨false,118665⟩⟩,
        ⟨⟨true,12728⟩,⟨true,12233⟩⟩, ⟨⟨false,1154⟩,⟨false,1565⟩⟩, ⟨⟨true,385⟩,⟨false,11⟩⟩], [
        ⟨⟨false,13183902848565⟩,⟨false,13196868850944⟩⟩,
        ⟨⟨true,1149643803844⟩,⟨true,1147412785979⟩⟩,
        ⟨⟨false,107454064893⟩,⟨false,107755520216⟩⟩,
        ⟨⟨true,10490521507⟩,⟨true,10452412438⟩⟩, ⟨⟨false,1041940130⟩,⟨false,1046609692⟩⟩,
        ⟨⟨true,106256876⟩,⟨true,105694492⟩⟩, ⟨⟨false,10864187⟩,⟨false,10931410⟩⟩,
        ⟨⟨true,1136523⟩,⟨true,1128273⟩⟩, ⟨⟨false,118042⟩,⟨false,119332⟩⟩,
        ⟨⟨true,12798⟩,⟨true,12305⟩⟩, ⟨⟨false,1163⟩,⟨false,1571⟩⟩, ⟨⟨true,385⟩,⟨false,11⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13291468540285⟩,⟨false,13304451133147⟩⟩, [
        ⟨⟨false,13237783038524⟩,⟨false,13250787624612⟩⟩,
        ⟨⟨true,1143847797161⟩,⟨true,1141613421469⟩⟩,
        ⟨⟨false,106938530443⟩,⟨false,107239339274⟩⟩,
        ⟨⟨true,10437568980⟩,⟨true,10399577352⟩⟩, ⟨⟨false,1036514937⟩,⟨false,1041167724⟩⟩,
        ⟨⟨true,105691142⟩,⟨true,105130952⟩⟩, ⟨⟨false,10805150⟩,⟨false,10872135⟩⟩,
        ⟨⟨true,1130271⟩,⟨true,1122021⟩⟩, ⟨⟨false,117364⟩,⟨false,118697⟩⟩,
        ⟨⟨true,12745⟩,⟨true,12202⟩⟩, ⟨⟨false,1138⟩,⟨false,1597⟩⟩, ⟨⟨true,402⟩,⟨false,42⟩⟩], [
        ⟨⟨false,13291468540285⟩,⟨false,13304451133147⟩⟩,
        ⟨⟨true,1149071586825⟩,⟨true,1146834589654⟩⟩,
        ⟨⟨false,107458948327⟩,⟨false,107760475179⟩⟩,
        ⟨⟨true,10490474615⟩,⟨true,10452364538⟩⟩, ⟨⟨false,1041940594⟩,⟨false,1046610216⟩⟩,
        ⟨⟨true,106256891⟩,⟨true,105694459⟩⟩, ⟨⟨false,10864171⟩,⟨false,10931442⟩⟩,
        ⟨⟨true,1136540⟩,⟨true,1128242⟩⟩, ⟨⟨false,118026⟩,⟨false,119364⟩⟩,
        ⟨⟨true,12815⟩,⟨true,12274⟩⟩, ⟨⟨false,1147⟩,⟨false,1603⟩⟩, ⟨⟨true,402⟩,⟨false,42⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13355607375868⟩,⟨false,13368610007924⟩⟩, [
        ⟨⟨false,13301908662454⟩,⟨false,13314933355442⟩⟩,
        ⟨⟨true,1142577439672⟩,⟨true,1140339046353⟩⟩,
        ⟨⟨false,106964808553⟩,⟨false,107265766067⟩⟩,
        ⟨⟨true,10437003660⟩,⟨true,10399007266⟩⟩, ⟨⟨false,1036527507⟩,⟨false,1041180472⟩⟩,
        ⟨⟨true,105690877⟩,⟨true,105130635⟩⟩, ⟨⟨false,10805136⟩,⟨false,10872169⟩⟩,
        ⟨⟨true,1130287⟩,⟨true,1121989⟩⟩, ⟨⟨false,117348⟩,⟨false,118729⟩⟩,
        ⟨⟨true,12761⟩,⟨true,12170⟩⟩, ⟨⟨false,1122⟩,⟨false,1629⟩⟩, ⟨⟨true,418⟩,⟨false,74⟩⟩], [
        ⟨⟨false,13355607375868⟩,⟨false,13368610007924⟩⟩,
        ⟨⟨true,1147800945067⟩,⟨true,1145559931034⟩⟩,
        ⟨⟨false,107485232772⟩,⟨false,107786908300⟩⟩,
        ⟨⟨true,10489909152⟩,⟨true,10451794306⟩⟩, ⟨⟨false,1041953167⟩,⟨false,1046622967⟩⟩,
        ⟨⟨true,106256626⟩,⟨true,105694142⟩⟩, ⟨⟨false,10864157⟩,⟨false,10931476⟩⟩,
        ⟨⟨true,1136556⟩,⟨true,1128210⟩⟩, ⟨⟨false,118010⟩,⟨false,119396⟩⟩,
        ⟨⟨true,12831⟩,⟨true,12242⟩⟩, ⟨⟨false,1131⟩,⟨false,1635⟩⟩, ⟨⟨true,418⟩,⟨false,74⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13393536940990⟩,⟨false,13406557591541⟩⟩, [
        ⟨⟨false,13339815410263⟩,⟨false,13352858191592⟩⟩,
        ⟨⟨true,1141274265881⟩,⟨true,1139033056155⟩⟩,
        ⟨⟨false,107010270891⟩,⟨false,107311404372⟩⟩,
        ⟨⟨true,10435394660⟩,⟨true,10397389435⟩⟩, ⟨⟨false,1036585224⟩,⟨false,1041238642⟩⟩,
        ⟨⟨true,105688801⟩,⟨true,105128494⟩⟩, ⟨⟨false,10805190⟩,⟨false,10872271⟩⟩,
        ⟨⟨true,1130303⟩,⟨true,1121957⟩⟩, ⟨⟨false,117332⟩,⟨false,118761⟩⟩,
        ⟨⟨true,12777⟩,⟨true,12138⟩⟩, ⟨⟨false,1106⟩,⟨false,1661⟩⟩, ⟨⟨true,434⟩,⟨false,106⟩⟩], [
        ⟨⟨false,13393536940990⟩,⟨false,13406557591541⟩⟩,
        ⟨⟨true,1146496963789⟩,⟨true,1144253134387⟩⟩,
        ⟨⟨false,107530724088⟩,⟨false,107832575589⟩⟩,
        ⟨⟨true,10488299100⟩,⟨true,10450175421⟩⟩, ⟨⟨false,1042010923⟩,⟨false,1046681177⟩⟩,
        ⟨⟨true,106254548⟩,⟨true,105691999⟩⟩, ⟨⟨false,10864211⟩,⟨false,10931579⟩⟩,
        ⟨⟨true,1136572⟩,⟨true,1128178⟩⟩, ⟨⟨false,117994⟩,⟨false,119428⟩⟩,
        ⟨⟨true,12847⟩,⟨true,12210⟩⟩, ⟨⟨false,1115⟩,⟨false,1667⟩⟩, ⟨⟨true,434⟩,⟨false,106⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13415782542315⟩,⟨false,13428817476511⟩⟩, [
        ⟨⟨false,13362034031687⟩,⟨false,13375091151786⟩⟩,
        ⟨⟨true,1140185043989⟩,⟨true,1137941817555⟩⟩,
        ⟨⟨false,107064056691⟩,⟨false,107365360768⟩⟩,
        ⟨⟨true,10432719258⟩,⟨true,10394702159⟩⟩, ⟨⟨false,1036719243⟩,⟨false,1041373463⟩⟩,
        ⟨⟨true,105682061⟩,⟨true,105121661⟩⟩, ⟨⟨false,10805508⟩,⟨false,10872641⟩⟩,
        ⟨⟨true,1130311⟩,⟨true,1121917⟩⟩, ⟨⟨false,117316⟩,⟨false,118793⟩⟩,
        ⟨⟨true,12793⟩,⟨true,12106⟩⟩, ⟨⟨false,1090⟩,⟨false,1693⟩⟩, ⟨⟨true,450⟩,⟨false,138⟩⟩], [
        ⟨⟨false,13415782542315⟩,⟨false,13428817476511⟩⟩,
        ⟨⟨true,1145406399932⟩,⟨true,1143160554721⟩⟩,
        ⟨⟨false,107584577118⟩,⟨false,107886599256⟩⟩,
        ⟨⟨true,10485620304⟩,⟨true,10447484746⟩⟩, ⟨⟨false,1042145115⟩,⟨false,1046816168⟩⟩,
        ⟨⟨true,106247801⟩,⟨true,105685157⟩⟩, ⟨⟨false,10864529⟩,⟨false,10931951⟩⟩,
        ⟨⟨true,1136580⟩,⟨true,1128138⟩⟩, ⟨⟨false,117978⟩,⟨false,119460⟩⟩,
        ⟨⟨true,12863⟩,⟨true,12178⟩⟩, ⟨⟨false,1099⟩,⟨false,1699⟩⟩, ⟨⟨true,450⟩,⟨false,138⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13428722114839⟩,⟨false,13441767576006⟩⟩, [
        ⟨⟨false,13374947173201⟩,⟨false,13388014857086⟩⟩,
        ⟨⟨true,1139361926634⟩,⟨true,1137117229780⟩⟩,
        ⟨⟨false,107116751836⟩,⟨false,107418206359⟩⟩,
        ⟨⟨true,10429330972⟩,⟨true,10391300591⟩⟩, ⟨⟨false,1036938045⟩,⟨false,1041593384⟩⟩,
        ⟨⟨true,105667892⟩,⟨true,105107361⟩⟩, ⟨⟨false,10806408⟩,⟨false,10873594⟩⟩,
        ⟨⟨true,1130274⟩,⟨true,1121832⟩⟩, ⟨⟨false,117300⟩,⟨false,118825⟩⟩,
        ⟨⟨true,12809⟩,⟨true,12074⟩⟩, ⟨⟨false,1074⟩,⟨false,1725⟩⟩, ⟨⟨true,466⟩,⟨false,170⟩⟩], [
        ⟨⟨false,13428722114839⟩,⟨false,13441767576006⟩⟩,
        ⟨⟨true,1144581583026⟩,⟨true,1142334268012⟩⟩,
        ⟨⟨false,107637382021⟩,⟨false,107939554685⟩⟩,
        ⟨⟨true,10482224898⟩,⟨true,10444076047⟩⟩, ⟨⟨false,1042364381⟩,⟨false,1047036552⟩⟩,
        ⟨⟨true,106233603⟩,⟨true,105670823⟩⟩, ⟨⟨false,10865431⟩,⟨false,10932907⟩⟩,
        ⟨⟨true,1136543⟩,⟨true,1128053⟩⟩, ⟨⟨false,117962⟩,⟨false,119492⟩⟩,
        ⟨⟨true,12879⟩,⟨true,12146⟩⟩, ⟨⟨false,1083⟩,⟨false,1731⟩⟩, ⟨⟨true,466⟩,⟨false,170⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13436186691802⟩,⟨false,13449239538687⟩⟩, [
        ⟨⟨false,13382388656230⟩,⟨false,13395463746849⟩⟩,
        ⟨⟨true,1138777495888⟩,⟨true,1136531729415⟩⟩,
        ⟨⟨false,107162783928⟩,⟨false,107464363519⟩⟩,
        ⟨⟨true,10425694781⟩,⟨true,10387651142⟩⟩, ⟨⟨false,1037226106⟩,⟨false,1041882783⟩⟩,
        ⟨⟨true,105645026⟩,⟨true,105084325⟩⟩, ⟨⟨false,10808207⟩,⟨false,10875454⟩⟩,
        ⟨⟨true,1130152⟩,⟨true,1121660⟩⟩, ⟨⟨false,117286⟩,⟨false,118859⟩⟩,
        ⟨⟨true,12825⟩,⟨true,12042⟩⟩, ⟨⟨false,1058⟩,⟨false,1757⟩⟩, ⟨⟨true,482⟩,⟨false,202⟩⟩], [
        ⟨⟨false,13436186691802⟩,⟨false,13449239538687⟩⟩,
        ⟨⟨true,1143995327968⟩,⟨true,1141746943399⟩⟩,
        ⟨⟨false,107683558635⟩,⟨false,107985856509⟩⟩,
        ⟨⟨true,10478577223⟩,⟨true,10440415093⟩⟩, ⟨⟨false,1042653357⟩,⟨false,1047326867⟩⟩,
        ⟨⟨true,106210664⟩,⟨true,105647711⟩⟩, ⟨⟨false,10867236⟩,⟨false,10934771⟩⟩,
        ⟨⟨true,1136420⟩,⟨true,1127881⟩⟩, ⟨⟨false,117948⟩,⟨false,119526⟩⟩,
        ⟨⟨true,12895⟩,⟨true,12114⟩⟩, ⟨⟨false,1067⟩,⟨false,1763⟩⟩, ⟨⟨true,482⟩,⟨false,202⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13440457400623⟩,⟨false,13453515243167⟩⟩, [
        ⟨⟨false,13386640706949⟩,⟨false,13399720802986⟩⟩,
        ⟨⟨true,1138380331083⟩,⟨true,1136133800704⟩⟩,
        ⟨⟨false,107199958193⟩,⟨false,107501637757⟩⟩,
        ⟨⟨true,10422208155⟩,⟨true,10384152233⟩⟩, ⟨⟨false,1037553793⟩,⟨false,1042211919⟩⟩,
        ⟨⟨true,105614184⟩,⟨true,105053279⟩⟩, ⟨⟨false,10811096⟩,⟨false,10878409⟩⟩,
        ⟨⟨true,1129900⟩,⟨true,1121359⟩⟩, ⟨⟨false,117289⟩,⟨false,118910⟩⟩,
        ⟨⟨true,12841⟩,⟨true,12010⟩⟩, ⟨⟨false,1042⟩,⟨false,1789⟩⟩, ⟨⟨true,498⟩,⟨false,234⟩⟩], [
        ⟨⟨false,13440457400623⟩,⟨false,13453515243167⟩⟩,
        ⟨⟨true,1143596413134⟩,⟨true,1141347264207⟩⟩,
        ⟨⟨false,107720897387⟩,⟨false,108023295403⟩⟩,
        ⟨⟨true,10475075104⟩,⟨true,10436900664⟩⟩, ⟨⟨false,1042982509⟩,⟨false,1047657471⟩⟩,
        ⟨⟨true,106179685⟩,⟨true,105616526⟩⟩, ⟨⟨false,10870137⟩,⟨false,10937738⟩⟩,
        ⟨⟨true,1136167⟩,⟨true,1127578⟩⟩, ⟨⟨false,117951⟩,⟨false,119577⟩⟩,
        ⟨⟨true,12911⟩,⟨true,12082⟩⟩, ⟨⟨false,1051⟩,⟨false,1795⟩⟩, ⟨⟨true,498⟩,⟨false,234⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13442880684058⟩,⟨false,13455941808925⟩⟩, [
        ⟨⟨false,13389049765317⟩,⟨false,13402133146370⟩⟩,
        ⟨⟨true,1138119315009⟩,⟨true,1135872250457⟩⟩,
        ⟨⟨false,107228282700⟩,⟨false,107530039950⟩⟩,
        ⟨⟨true,10419129734⟩,⟨true,10381063089⟩⟩, ⟨⟨false,1037888877⟩,⟨false,1042548451⟩⟩,
        ⟨⟨true,105577672⟩,⟨true,105016541⟩⟩, ⟨⟨false,10815060⟩,⟨false,10882447⟩⟩,
        ⟨⟨true,1129489⟩,⟨true,1120895⟩⟩, ⟨⟨false,117313⟩,⟨false,118982⟩⟩,
        ⟨⟨true,12857⟩,⟨true,11978⟩⟩, ⟨⟨false,1026⟩,⟨false,1821⟩⟩, ⟨⟨true,514⟩,⟨false,266⟩⟩], [
        ⟨⟨false,13442880684058⟩,⟨false,13455941808925⟩⟩,
        ⟨⟨true,1143333850985⟩,⟨true,1141084167082⟩⟩,
        ⟨⟨false,107749390196⟩,⟨false,108051866108⟩⟩,
        ⟨⟨true,10471978333⟩,⟨true,10433793134⟩⟩, ⟨⟨false,1043319597⟩,⟨false,1047996014⟩⟩,
        ⟨⟨true,106142955⟩,⟨true,105579566⟩⟩, ⟨⟨false,10874128⟩,⟨false,10941797⟩⟩,
        ⟨⟨true,1135751⟩,⟨true,1127114⟩⟩, ⟨⟨false,117975⟩,⟨false,119649⟩⟩,
        ⟨⟨true,12927⟩,⟨true,12050⟩⟩, ⟨⟨false,1035⟩,⟨false,1827⟩⟩, ⟨⟨true,514⟩,⟨false,266⟩⟩,
        ⟨⟨true,253⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,922804401883⟩,⟨false,932621469988⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,922804401883⟩,⟨false,932621469988⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z103B0
