import Discharge.CalEarly.P3Z30D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z30B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z30D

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

private def midA : Iv := ⟨⟨false,22458770003872⟩,⟨false,22460808496891⟩⟩
private def halfA : Iv := ⟨⟨false,4008092194778⟩,⟨false,4008155459016⟩⟩
private def midB : Iv := ⟨⟨false,30619458713533⟩,⟨false,30620509592162⟩⟩
private def halfB : Iv := ⟨⟨false,4151545636254⟩,⟨false,4152596514883⟩⟩
private def midDiff : Iv := ⟨⟨true,8160688709664⟩,⟨true,8159701095268⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4134871538251⟩,⟨true,4134819216189⟩⟩,
    ⟨⟨false,131945949078⟩,⟨false,131946874240⟩⟩, ⟨⟨false,1169672641⟩,⟨false,1169763504⟩⟩,
    ⟨⟨true,13625835⟩,⟨true,13625705⟩⟩, ⟨⟨true,1038225⟩,⟨true,1038132⟩⟩,
    ⟨⟨false,10975⟩,⟨false,10979⟩⟩, ⟨⟨false,1340⟩,⟨false,1344⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4134817228635⟩,⟨false,4134873561722⟩⟩,
    ⟨⟨false,132070262509⟩,⟨false,132106273215⟩⟩, ⟨⟨false,1460500148⟩,⟨false,1461170425⟩⟩,
    ⟨⟨true,12515567⟩,⟨true,12502933⟩⟩, ⟨⟨true,1315954⟩,⟨true,1314683⟩⟩,
    ⟨⟨false,5682⟩,⟨false,5707⟩⟩, ⟨⟨false,2028⟩,⟨false,2037⟩⟩, ⟨⟨false,21⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1781963371932⟩,⟨false,1782547023091⟩⟩, [
        ⟨⟨false,1770785313422⟩,⟨false,1771374233646⟩⟩,
        ⟨⟨true,198587210945⟩,⟨true,198430123102⟩⟩,
        ⟨⟨false,22266207295⟩,⟨false,22294283361⟩⟩, ⟨⟨true,2506294898⟩,⟨true,2501940260⟩⟩,
        ⟨⟨false,281509995⟩,⟨false,282137920⟩⟩, ⟨⟨true,31803498⟩,⟨true,31716849⟩⟩,
        ⟨⟨false,3578134⟩,⟨false,3589764⟩⟩, ⟨⟨true,405732⟩,⟨true,404180⟩⟩,
        ⟨⟨false,45704⟩,⟨false,45930⟩⟩, ⟨⟨true,5225⟩,⟨true,5154⟩⟩,
        ⟨⟨false,562⟩,⟨false,615⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1781963371932⟩,⟨false,1782547023091⟩⟩,
        ⟨⟨true,199843253160⟩,⟨true,199686154607⟩⟩,
        ⟨⟨false,22407532918⟩,⟨false,22435679451⟩⟩, ⟨⟨true,2522233656⟩,⟨true,2517863107⟩⟩,
        ⟨⟨false,283306353⟩,⟨false,283936988⟩⟩, ⟨⟨true,32006833⟩,⟨true,31919767⟩⟩,
        ⟨⟨false,3601085⟩,⟨false,3612779⟩⟩, ⟨⟨true,408340⟩,⟨true,406777⟩⟩,
        ⟨⟨false,45994⟩,⟨false,46226⟩⟩, ⟨⟨true,5260⟩,⟨true,5188⟩⟩,
        ⟨⟨false,566⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3083789928245⟩,⟨false,3084750583671⟩⟩, [
        ⟨⟨false,3066415816500⟩,⟨false,3067385593055⟩⟩,
        ⟨⟨true,325071049674⟩,⟨true,324810221034⟩⟩,
        ⟨⟨false,34616328962⟩,⟨false,34661214872⟩⟩, ⟨⟨true,3717677656⟩,⟨true,3711007859⟩⟩,
        ⟨⟨false,400088742⟩,⟨false,401011025⟩⟩, ⟨⟨true,43489279⟩,⟨true,43366915⟩⟩,
        ⟨⟨false,4724696⟩,⟨false,4740553⟩⟩, ⟨⟨true,519268⟩,⟨true,517200⟩⟩,
        ⟨⟨false,56846⟩,⟨false,57168⟩⟩, ⟨⟨true,6359⟩,⟨true,6234⟩⟩,
        ⟨⟨false,647⟩,⟨false,751⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3083789928245⟩,⟨false,3084750583671⟩⟩,
        ⟨⟨true,326933644742⟩,⟨true,326672846123⟩⟩,
        ⟨⟨false,34817146442⟩,⟨false,34862132598⟩⟩, ⟨⟨true,3739467717⟩,⟨true,3732775681⟩⟩,
        ⟨⟨false,402460358⟩,⟨false,403386311⟩⟩, ⟨⟨true,43749459⟩,⟨true,43626543⟩⟩,
        ⟨⟨false,4753249⟩,⟨false,4769186⟩⟩, ⟨⟨true,522430⟩,⟨true,520352⟩⟩,
        ⟨⟨false,57190⟩,⟨false,57519⟩⟩, ⟨⟨true,6402⟩,⟨true,6273⟩⟩,
        ⟨⟨false,651⟩,⟨false,758⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4026988071845⟩,⟨false,4028186136778⟩⟩, [
        ⟨⟨false,4006361772990⟩,⟨false,4007571597572⟩⟩,
        ⟨⟨true,403116664347⟩,⟨true,402787639477⟩⟩,
        ⟨⟨false,41101833023⟩,⟨false,41156524112⟩⟩, ⟨⟨true,4259619700⟩,⟨true,4251777792⟩⟩,
        ⟨⟨false,445290686⟩,⟨false,446341442⟩⟩, ⟨⟨true,47290221⟩,⟨true,47154439⟩⟩,
        ⟨⟨false,5042800⟩,⟨false,5060038⟩⟩, ⟨⟨true,546198⟩,⟨true,543965⟩⟩,
        ⟨⟨false,59082⟩,⟨false,59465⟩⟩, ⟨⟨true,6575⟩,⟨true,6399⟩⟩,
        ⟨⟨false,639⟩,⟨false,792⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4026988071845⟩,⟨false,4028186136778⟩⟩,
        ⟨⟨true,405250391275⟩,⟨true,404921438121⟩⟩,
        ⟨⟨false,41325317563⟩,⟨false,41380120719⟩⟩, ⟨⟨true,4283311391⟩,⟨true,4275444930⟩⟩,
        ⟨⟨false,447821829⟩,⟨false,448876563⟩⟩, ⟨⟨true,47563867⟩,⟨true,47427495⟩⟩,
        ⟨⟨false,5072484⟩,⟨false,5089809⟩⟩, ⟨⟨true,549456⟩,⟨true,547214⟩⟩,
        ⟨⟨false,59436⟩,⟨false,59822⟩⟩, ⟨⟨true,6619⟩,⟨true,6439⟩⟩,
        ⟨⟨false,643⟩,⟨false,799⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4704704798309⟩,⟨false,4706047802627⟩⟩, [
        ⟨⟨false,4682491049137⟩,⟨false,4683847504752⟩⟩,
        ⟨⟨true,449345408423⟩,⟨true,448971628253⟩⟩,
        ⟨⟨false,44268503175⟩,⟨false,44328727084⟩⟩, ⟨⟨true,4478113861⟩,⟨true,4469715858⟩⟩,
        ⟨⟨false,460344437⟩,⟨false,461446138⟩⟩, ⟨⟨true,48338171⟩,⟨true,48197933⟩⟩,
        ⟨⟨false,5115369⟩,⟨false,5133011⟩⟩, ⟨⟨true,551317⟩,⟨true,549011⟩⟩,
        ⟨⟨false,59412⟩,⟨false,59846⟩⟩, ⟨⟨true,6624⟩,⟨true,6400⟩⟩,
        ⟨⟨false,623⟩,⟨false,824⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4704704798309⟩,⟨false,4706047802627⟩⟩,
        ⟨⟨true,451588360128⟩,⟨true,451214679741⟩⟩,
        ⟨⟨false,44499534249⟩,⟨false,44559874572⟩⟩, ⟨⟨true,4502329423⟩,⟨true,4493906118⟩⟩,
        ⟨⟨false,462911964⟩,⟨false,464017732⟩⟩, ⟨⟨true,48614365⟩,⟨true,48473526⟩⟩,
        ⟨⟨false,5145229⟩,⟨false,5162958⟩⟩, ⟨⟨true,554586⟩,⟨true,552271⟩⟩,
        ⟨⟨false,59767⟩,⟨false,60204⟩⟩, ⟨⟨true,6668⟩,⟨true,6440⟩⟩,
        ⟨⟨false,627⟩,⟨false,831⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5187640071687⟩,⟨false,5189068105576⟩⟩, [
        ⟨⟨false,5164727914103⟩,⟨false,5166170401017⟩⟩,
        ⟨⟨true,475215282967⟩,⟨true,474812109474⟩⟩,
        ⟨⟨false,45661796369⟩,⟨false,45724997027⟩⟩, ⟨⟨true,4553934498⟩,⟨true,4545296456⟩⟩,
        ⟨⟨false,464468366⟩,⟨false,465587649⟩⟩, ⟨⟨true,48565682⟩,⟨true,48424198⟩⟩,
        ⟨⟨false,5127833⟩,⟨false,5145592⟩⟩, ⟨⟨true,552037⟩,⟨true,549680⟩⟩,
        ⟨⟨false,59426⟩,⟨false,59909⟩⟩, ⟨⟨true,6656⟩,⟨true,6384⟩⟩,
        ⟨⟨false,607⟩,⟨false,856⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5187640071687⟩,⟨false,5189068105576⟩⟩,
        ⟨⟨true,477496106046⟩,⟨true,477093046883⟩⟩,
        ⟨⟨false,45894894637⟩,⟨false,45958213165⟩⟩, ⟨⟨true,4578263694⟩,⟨true,4569600142⟩⟩,
        ⟨⟨false,467042147⟩,⟨false,468165518⟩⟩, ⟨⟨true,48842226⟩,⟨true,48700136⟩⟩,
        ⟨⟨false,5157715⟩,⟨false,5175559⟩⟩, ⟨⟨true,555308⟩,⟨true,552940⟩⟩,
        ⟨⟨false,59781⟩,⟨false,60267⟩⟩, ⟨⟨true,6700⟩,⟨true,6424⟩⟩,
        ⟨⟨false,611⟩,⟨false,863⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5528931283252⟩,⟨false,5530406524200⟩⟩, [
        ⟨⟨false,5505758676071⟩,⟨false,5507248900957⟩⟩,
        ⟨⟨true,488464748626⟩,⟨true,488042193936⟩⟩,
        ⟨⟨false,46181214942⟩,⟨false,46245899915⟩⟩, ⟨⟨true,4574649165⟩,⟨true,4565922036⟩⟩,
        ⟨⟨false,465296163⟩,⟨false,466420316⟩⟩, ⟨⟨true,48599502⟩,⟨true,48457736⟩⟩,
        ⟨⟨false,5129183⟩,⟨false,5147000⟩⟩, ⟨⟨true,552117⟩,⟨true,549712⟩⟩,
        ⟨⟨false,59410⟩,⟨false,59941⟩⟩, ⟨⟨true,6688⟩,⟨true,6368⟩⟩,
        ⟨⟨false,591⟩,⟨false,888⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5528931283252⟩,⟨false,5530406524200⟩⟩,
        ⟨⟨true,490755908150⟩,⟨true,490333473413⟩⟩,
        ⟨⟨false,46414728283⟩,⟨false,46479531552⟩⟩, ⟨⟨true,4598995228⟩,⟨true,4590242547⟩⟩,
        ⟨⟨false,467870628⟩,⟨false,468998878⟩⟩, ⟨⟨true,48876072⟩,⟨true,48733704⟩⟩,
        ⟨⟨false,5159066⟩,⟨false,5176967⟩⟩, ⟨⟨true,555389⟩,⟨true,552972⟩⟩,
        ⟨⟨false,59765⟩,⟨false,60299⟩⟩, ⟨⟨true,6732⟩,⟨true,6408⟩⟩,
        ⟨⟨false,595⟩,⟨false,895⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5768128838858⟩,⟨false,5769628147038⟩⟩, [
        ⟨⟨false,5744885261130⟩,⟨false,5746399784039⟩⟩,
        ⟨⟨true,494201410227⟩,⟨true,493765981745⟩⟩,
        ⟨⟨false,46322582145⟩,⟨false,46387906426⟩⟩, ⟨⟨true,4578264204⟩,⟨true,4569512205⟩⟩,
        ⟨⟨false,465389550⟩,⟨false,466514617⟩⟩, ⟨⟨true,48602032⟩,⟨true,48460196⟩⟩,
        ⟨⟨false,5129226⟩,⟨false,5147091⟩⟩, ⟨⟨true,552149⟩,⟨true,549696⟩⟩,
        ⟨⟨false,59394⟩,⟨false,59973⟩⟩, ⟨⟨true,6720⟩,⟨true,6352⟩⟩,
        ⟨⟨false,575⟩,⟨false,920⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5768128838858⟩,⟨false,5769628147038⟩⟩,
        ⟨⟨true,496494370723⟩,⟨true,496059063464⟩⟩,
        ⟨⟨false,46556142370⟩,⟨false,46621585042⟩⟩, ⟨⟨true,4602611517⟩,⟨true,4593833962⟩⟩,
        ⟨⟨false,467964048⟩,⟨false,469093215⟩⟩, ⟨⟨true,48878604⟩,⟨true,48736164⟩⟩,
        ⟨⟨false,5159109⟩,⟨false,5177058⟩⟩, ⟨⟨true,555421⟩,⟨true,552956⟩⟩,
        ⟨⟨false,59749⟩,⟨false,60331⟩⟩, ⟨⟨true,6764⟩,⟨true,6392⟩⟩,
        ⟨⟨false,579⟩,⟨false,927⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5934387325448⟩,⟨false,5935897101394⟩⟩, [
        ⟨⟨false,5911135396747⟩,⟨false,5912660441799⟩⟩,
        ⟨⟨true,495708061865⟩,⟨true,495263992678⟩⟩,
        ⟨⟨false,46339138736⟩,⟨false,46404643687⟩⟩, ⟨⟨true,4578470095⟩,⟨true,4569714762⟩⟩,
        ⟨⟨false,465392159⟩,⟨false,466517321⟩⟩, ⟨⟨true,48602095⟩,⟨true,48460211⟩⟩,
        ⟨⟨false,5129210⟩,⟨false,5147123⟩⟩, ⟨⟨true,552181⟩,⟨true,549680⟩⟩,
        ⟨⟨false,59378⟩,⟨false,60005⟩⟩, ⟨⟨true,6752⟩,⟨true,6336⟩⟩,
        ⟨⟨false,559⟩,⟨false,952⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5934387325448⟩,⟨false,5935897101394⟩⟩,
        ⟨⟨true,498001124484⟩,⟨true,497557176506⟩⟩,
        ⟨⟨false,46572700283⟩,⟨false,46638323634⟩⟩, ⟨⟨true,4602817426⟩,⟨true,4594036536⟩⟩,
        ⟨⟨false,467966657⟩,⟨false,469095919⟩⟩, ⟨⟨true,48878667⟩,⟨true,48736179⟩⟩,
        ⟨⟨false,5159093⟩,⟨false,5177090⟩⟩, ⟨⟨true,555453⟩,⟨true,552940⟩⟩,
        ⟨⟨false,59733⟩,⟨false,60363⟩⟩, ⟨⟨true,6796⟩,⟨true,6376⟩⟩,
        ⟨⟨false,563⟩,⟨false,959⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6048990929174⟩,⟨false,6050507878760⟩⟩, [
        ⟨⟨false,6025735886042⟩,⟨false,6027268132148⟩⟩,
        ⟨⟨true,495028389977⟩,⟨true,494578435329⟩⟩,
        ⟨⟨false,46345300416⟩,⟨false,46410884598⟩⟩, ⟨⟨true,4578407099⟩,⟨true,4569650563⟩⟩,
        ⟨⟨false,465392830⟩,⟨false,466518055⟩⟩, ⟨⟨true,48602108⟩,⟨true,48460176⟩⟩,
        ⟨⟨false,5129194⟩,⟨false,5147155⟩⟩, ⟨⟨true,552198⟩,⟨true,549649⟩⟩,
        ⟨⟨false,59362⟩,⟨false,60037⟩⟩, ⟨⟨true,6769⟩,⟨true,6305⟩⟩,
        ⟨⟨false,543⟩,⟨false,984⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6048990929174⟩,⟨false,6050507878760⟩⟩,
        ⟨⟨true,497321420657⟩,⟨true,496871587498⟩⟩,
        ⟨⟨false,46578862309⟩,⟨false,46644564901⟩⟩, ⟨⟨true,4602754425⟩,⟨true,4593972333⟩⟩,
        ⟨⟨false,467967328⟩,⟨false,469096653⟩⟩, ⟨⟨true,48878680⟩,⟨true,48736144⟩⟩,
        ⟨⟨false,5159077⟩,⟨false,5177122⟩⟩, ⟨⟨true,555470⟩,⟨true,552909⟩⟩,
        ⟨⟨false,59717⟩,⟨false,60395⟩⟩, ⟨⟨true,6813⟩,⟨true,6345⟩⟩,
        ⟨⟨false,547⟩,⟨false,991⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6127333711245⟩,⟨false,6128858854606⟩⟩, [
        ⟨⟨false,6104060594441⟩,⟨false,6105601111875⟩⟩,
        ⟨⟨true,493384330152⟩,⟨true,492930301604⟩⟩,
        ⟨⟨false,46381284234⟩,⟨false,46447030714⟩⟩, ⟨⟨true,4577589294⟩,⟨true,4568827084⟩⟩,
        ⟨⟨false,465412026⟩,⟨false,466537458⟩⟩, ⟨⟨true,48601666⟩,⟨true,48459684⟩⟩,
        ⟨⟨false,5129184⟩,⟨false,5147193⟩⟩, ⟨⟨true,552214⟩,⟨true,549617⟩⟩,
        ⟨⟨false,59346⟩,⟨false,60069⟩⟩, ⟨⟨true,6785⟩,⟨true,6273⟩⟩,
        ⟨⟨false,527⟩,⟨false,1016⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6127333711245⟩,⟨false,6128858854606⟩⟩,
        ⟨⟨true,495676949938⟩,⟨true,495223043912⟩⟩,
        ⟨⟨false,46614855780⟩,⟨false,46680720669⟩⟩, ⟨⟨true,4601936386⟩,⟨true,4593148617⟩⟩,
        ⟨⟨false,467986531⟩,⟨false,469116062⟩⟩, ⟨⟨true,48878238⟩,⟨true,48735651⟩⟩,
        ⟨⟨false,5159067⟩,⟨false,5177160⟩⟩, ⟨⟨true,555486⟩,⟨true,552877⟩⟩,
        ⟨⟨false,59701⟩,⟨false,60427⟩⟩, ⟨⟨true,6829⟩,⟨true,6313⟩⟩,
        ⟨⟨false,531⟩,⟨false,1023⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6180446010141⟩,⟨false,6181978955303⟩⟩, [
        ⟨⟨false,6157137668635⟩,⟨false,6158686078315⟩⟩,
        ⟨⟨true,491467418716⟩,⟨true,491010532611⟩⟩,
        ⟨⟨false,46451520908⟩,⟨false,46517462692⟩⟩, ⟨⟨true,4574979443⟩,⟨true,4566206583⟩⟩,
        ⟨⟨false,465510287⟩,⟨false,466636304⟩⟩, ⟨⟨true,48597942⟩,⟨true,48455886⟩⟩,
        ⟨⟨false,5129305⟩,⟨false,5147362⟩⟩, ⟨⟨true,552230⟩,⟨true,549585⟩⟩,
        ⟨⟨false,59330⟩,⟨false,60101⟩⟩, ⟨⟨true,6801⟩,⟨true,6241⟩⟩,
        ⟨⟨false,511⟩,⟨false,1048⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6180446010141⟩,⟨false,6181978955303⟩⟩,
        ⟨⟨true,493758729621⟩,⟨true,493301967690⟩⟩,
        ⟨⟨false,46685141753⟩,⟨false,46751201937⟩⟩, ⟨⟨true,4599324654⟩,⟨true,4590526231⟩⟩,
        ⟨⟨false,468084865⟩,⟨false,469214981⟩⟩, ⟨⟨true,48874509⟩,⟨true,48731849⟩⟩,
        ⟨⟨false,5159188⟩,⟨false,5177329⟩⟩, ⟨⟨true,555502⟩,⟨true,552845⟩⟩,
        ⟨⟨false,59685⟩,⟨false,60459⟩⟩, ⟨⟨true,6845⟩,⟨true,6281⟩⟩,
        ⟨⟨false,515⟩,⟨false,1055⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6216155743120⟩,⟨false,6217695455521⟩⟩, [
        ⟨⟨false,6192800002087⟩,⟨false,6194355262663⟩⟩,
        ⟨⟨true,489637724850⟩,⟨true,489178811388⟩⟩,
        ⟨⟨false,46546074482⟩,⟨false,46612210636⟩⟩, ⟨⟨true,4570057947⟩,⟨true,4561270578⟩⟩,
        ⟨⟨false,465768235⟩,⟨false,466895288⟩⟩, ⟨⟨true,48584350⟩,⟨true,48442181⟩⟩,
        ⟨⟨false,5130004⟩,⟨false,5148111⟩⟩, ⟨⟨true,552215⟩,⟨true,549522⟩⟩,
        ⟨⟨false,59314⟩,⟨false,60133⟩⟩, ⟨⟨true,6817⟩,⟨true,6209⟩⟩,
        ⟨⟨false,495⟩,⟨false,1080⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6216155743120⟩,⟨false,6217695455521⟩⟩,
        ⟨⟨true,491926568720⟩,⟨true,491467781344⟩⟩,
        ⟨⟨false,46779824650⟩,⟨false,46846079210⟩⟩, ⟨⟨true,4594396332⟩,⟨true,4585583396⟩⟩,
        ⟨⟨false,468343176⟩,⟨false,469474323⟩⟩, ⟨⟨true,48860900⟩,⟨true,48718126⟩⟩,
        ⟨⟨false,5159888⟩,⟨false,5178082⟩⟩, ⟨⟨true,555487⟩,⟨true,552782⟩⟩,
        ⟨⟨false,59669⟩,⟨false,60491⟩⟩, ⟨⟨true,6861⟩,⟨true,6249⟩⟩,
        ⟨⟨false,499⟩,⟨false,1087⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6239966516314⟩,⟨false,6241511763090⟩⟩, [
        ⟨⟨false,6216557782464⟩,⟨false,6218118645958⟩⟩,
        ⟨⟨true,488056385004⟩,⟨true,487596020825⟩⟩,
        ⟨⟨false,46651783701⟩,⟨false,46718095800⟩⟩, ⟨⟨true,4562960800⟩,⟨true,4554156554⟩⟩,
        ⟨⟨false,466246756⟩,⟨false,467375314⟩⟩, ⟨⟨true,48551969⟩,⟨true,48409630⟩⟩,
        ⟨⟨false,5132183⟩,⟨false,5150350⟩⟩, ⟨⟨true,552088⟩,⟨true,549347⟩⟩,
        ⟨⟨false,59300⟩,⟨false,60167⟩⟩, ⟨⟨true,6833⟩,⟨true,6177⟩⟩,
        ⟨⟨false,479⟩,⟨false,1112⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6239966516314⟩,⟨false,6241511763090⟩⟩,
        ⟨⟨true,490341671120⟩,⟨true,489881434838⟩⟩,
        ⟨⟨false,46885773766⟩,⟨false,46952204302⟩⟩, ⟨⟨true,4587282943⟩,⟨true,4578453117⟩⟩,
        ⟨⟨false,468822804⟩,⟨false,469955456⟩⟩, ⟨⟨true,48828446⟩,⟨true,48685502⟩⟩,
        ⟨⟨false,5162070⟩,⟨false,5180324⟩⟩, ⟨⟨true,555360⟩,⟨true,552607⟩⟩,
        ⟨⟨false,59655⟩,⟨false,60525⟩⟩, ⟨⟨true,6877⟩,⟨true,6217⟩⟩,
        ⟨⟨false,483⟩,⟨false,1119⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6255711991989⟩,⟨false,6257261579270⟩⟩, [
        ⟨⟨false,6232250351311⟩,⟨false,6233815606921⟩⟩,
        ⟨⟨true,486771490626⟩,⟨true,486310073501⟩⟩,
        ⟨⟨false,46757290575⟩,⟨false,46823753375⟩⟩, ⟨⟨true,4554272174⟩,⟨true,4545450346⟩⟩,
        ⟨⟨false,466964331⟩,⟨false,468094778⟩⟩, ⟨⟨true,48492557⟩,⟨true,48349984⟩⟩,
        ⟨⟨false,5137096⟩,⟨false,5155327⟩⟩, ⟨⟨true,551700⟩,⟨true,548910⟩⟩,
        ⟨⟨false,59311⟩,⟨false,60226⟩⟩, ⟨⟨true,6849⟩,⟨true,6145⟩⟩,
        ⟨⟨false,463⟩,⟨false,1144⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6255711991989⟩,⟨false,6257261579270⟩⟩,
        ⟨⟨true,489052419752⟩,⟨true,488591132190⟩⟩,
        ⟨⟨false,46991640475⟩,⟨false,47058221798⟩⟩, ⟨⟨true,4578564511⟩,⟨true,4569717084⟩⟩,
        ⟨⟨false,469542854⟩,⟨false,470677399⟩⟩, ⟨⟨true,48768828⟩,⟨true,48625649⟩⟩,
        ⟨⟨false,5167001⟩,⟨false,5185320⟩⟩, ⟨⟨true,554971⟩,⟨true,552168⟩⟩,
        ⟨⟨false,59666⟩,⟨false,60584⟩⟩, ⟨⟨true,6893⟩,⟨true,6185⟩⟩,
        ⟨⟨false,467⟩,⟨false,1151⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6266038023905⟩,⟨false,6267590907395⟩⟩, [
        ⟨⟨false,6242527509875⟩,⟨false,6244096097942⟩⟩,
        ⟨⟨true,485771938238⟩,⟨true,485309742915⟩⟩,
        ⟨⟨false,46854705420⟩,⟨false,46921292679⟩⟩, ⟨⟨true,4544758687⟩,⟨true,4535919852⟩⟩,
        ⟨⟨false,467895332⟩,⟨false,469027917⟩⟩, ⟨⟨true,48401284⟩,⟨true,48258409⟩⟩,
        ⟨⟨false,5146045⟩,⟨false,5164350⟩⟩, ⟨⟨true,550842⟩,⟨true,547999⟩⟩,
        ⟨⟨false,59374⟩,⟨false,60337⟩⟩, ⟨⟨true,6865⟩,⟨true,6113⟩⟩,
        ⟨⟨false,447⟩,⟨false,1176⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6266038023905⟩,⟨false,6267590907395⟩⟩,
        ⟨⟨true,488048094312⟩,⟨true,487586029778⟩⟩,
        ⟨⟨false,47089522414⟩,⟨false,47156228334⟩⟩, ⟨⟨true,4569005218⟩,⟨true,4560140750⟩⟩,
        ⟨⟨false,470478357⟩,⟨false,471615045⟩⟩, ⟨⟨true,48677111⟩,⟨true,48533631⟩⟩,
        ⟨⟨false,5175994⟩,⟨false,5194389⟩⟩, ⟨⟨true,554107⟩,⟨true,551251⟩⟩,
        ⟨⟨false,59729⟩,⟨false,60695⟩⟩, ⟨⟨true,6909⟩,⟨true,6153⟩⟩,
        ⟨⟨false,451⟩,⟨false,1183⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6272753959623⟩,⟨false,6274309281475⟩⟩, [
        ⟨⟨false,6249200825842⟩,⟨false,6250771876070⟩⟩,
        ⟨⟨true,485019842212⟩,⟨true,484557074242⟩⟩,
        ⟨⟨false,46939598603⟩,⟨false,47006285879⟩⟩, ⟨⟨true,4535161590⟩,⟨true,4526307155⟩⟩,
        ⟨⟨false,468981947⟩,⟨false,470116810⟩⟩, ⟨⟨true,48278080⟩,⟨true,48134856⟩⟩,
        ⟨⟨false,5160017⟩,⟨false,5178408⟩⟩, ⟨⟨true,549273⟩,⟨true,546378⟩⟩,
        ⟨⟨false,59531⟩,⟨false,60543⟩⟩, ⟨⟨true,6868⟩,⟨true,6068⟩⟩,
        ⟨⟨false,431⟩,⟨false,1208⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6272753959623⟩,⟨false,6274309281475⟩⟩,
        ⟨⟨true,487291180041⟩,⟨true,486828543549⟩⟩,
        ⟨⟨false,47174961140⟩,⟨false,47241767254⟩⟩, ⟨⟨true,4559346257⟩,⟨true,4550466144⟩⟩,
        ⟨⟨false,471572002⟩,⟨false,472710973⟩⟩, ⟨⟨true,48553106⟩,⟨true,48409279⟩⟩,
        ⟨⟨false,5190057⟩,⟨false,5208541⟩⟩, ⟨⟨true,552530⟩,⟨true,549620⟩⟩,
        ⟨⟨false,59888⟩,⟨false,60904⟩⟩, ⟨⟨true,6912⟩,⟨true,6108⟩⟩,
        ⟨⟨false,435⟩,⟨false,1215⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5563259340297⟩,⟨false,5569972841030⟩⟩, [
        ⟨⟨false,5528323745430⟩,⟨false,5535043336518⟩⟩,
        ⟨⟨true,620884045691⟩,⟨true,619648667839⟩⟩,
        ⟨⟨false,69547552817⟩,⟨false,69741064429⟩⟩, ⟨⟨true,7844213852⟩,⟨true,7816216959⟩⟩,
        ⟨⟨false,879595649⟩,⟨false,883459003⟩⟩, ⟨⟨true,99630454⟩,⟨true,99113699⟩⟩,
        ⟨⟨false,11182520⟩,⟨false,11250165⟩⟩, ⟨⟨true,1271984⟩,⟨true,1263245⟩⟩,
        ⟨⟨false,142865⟩,⟨false,144011⟩⟩, ⟨⟨true,16342⟩,⟨true,16163⟩⟩,
        ⟨⟨false,1808⟩,⟨false,1876⟩⟩, ⟨⟨true,237⟩,⟨true,184⟩⟩], [
        ⟨⟨false,5563259340297⟩,⟨false,5569972841030⟩⟩,
        ⟨⟨true,624812819802⟩,⟨true,623574994139⟩⟩,
        ⟨⟨false,69989404353⟩,⟨false,70183548579⟩⟩, ⟨⟨true,7894114585⟩,⟨true,7866005637⟩⟩,
        ⟨⟨false,885213120⟩,⟨false,889093776⟩⟩, ⟨⟨true,100267539⟩,⟨true,99748296⟩⟩,
        ⟨⟨false,11254299⟩,⟨false,11322282⟩⟩, ⟨⟨true,1280161⟩,⟨true,1271372⟩⟩,
        ⟨⟨false,143789⟩,⟨false,144937⟩⟩, ⟨⟨true,16444⟩,⟨true,16266⟩⟩,
        ⟨⟨false,1820⟩,⟨false,1892⟩⟩, ⟨⟨true,238⟩,⟨true,184⟩⟩, ⟨⟨true,3⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9064667432041⟩,⟨false,9075086459723⟩⟩, [
        ⟨⟨false,9013012511025⟩,⟨false,9023444882304⟩⟩,
        ⟨⟨true,961901483066⟩,⟨true,960014371383⟩⟩,
        ⟨⟨false,102852266261⟩,⟨false,103138294241⟩⟩,
        ⟨⟨true,11120776303⟩,⟨true,11080847700⟩⟩, ⟨⟨false,1200163340⟩,⟨false,1205483977⟩⟩,
        ⟨⟨true,131334267⟩,⟨true,130645598⟩⟩, ⟨⟨false,14289296⟩,⟨false,14376765⟩⟩,
        ⟨⟨true,1580855⟩,⟨true,1569839⟩⟩, ⟨⟨false,173156⟩,⟨false,174587⟩⟩,
        ⟨⟨true,19394⟩,⟨true,19139⟩⟩, ⟨⟨false,2081⟩,⟨false,2204⟩⟩, ⟨⟨true,293⟩,⟨true,187⟩⟩], [
        ⟨⟨false,9064667432041⟩,⟨false,9075086459723⟩⟩,
        ⟨⟨true,967469873669⟩,⟨true,965579590371⟩⟩,
        ⟨⟨false,103455048775⟩,⟨false,103741923519⟩⟩,
        ⟨⟨true,11186542131⟩,⟨true,11146466115⟩⟩, ⟨⟨false,1207340505⟩,⟨false,1212683356⟩⟩,
        ⟨⟨true,132125912⟩,⟨true,131434123⟩⟩, ⟨⟨false,14376289⟩,⟨false,14464176⟩⟩,
        ⟨⟨true,1590546⟩,⟨true,1579473⟩⟩, ⟨⟨false,174229⟩,⟨false,175664⟩⟩,
        ⟨⟨true,19511⟩,⟨true,19257⟩⟩, ⟨⟨false,2096⟩,⟨false,2221⟩⟩, ⟨⟨true,294⟩,⟨true,188⟩⟩,
        ⟨⟨true,19⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11248846470235⟩,⟨false,11261252903784⟩⟩, [
        ⟨⟨false,11189616574440⟩,⟨false,11202041918073⟩⟩,
        ⟨⟨true,1143283398225⟩,⟨true,1141058951858⟩⟩,
        ⟨⟨false,117948774199⟩,⟨false,118277515035⟩⟩,
        ⟨⟨true,12387518770⟩,⟨true,12342777119⟩⟩, ⟨⟨false,1305903788⟩,⟨false,1311733871⟩⟩,
        ⟨⟨true,140267368⟩,⟨true,139526797⟩⟩, ⟨⟨false,15036939⟩,⟨false,15129589⟩⟩,
        ⟨⟨true,1644453⟩,⟨true,1632903⟩⟩, ⟨⟨false,178468⟩,⟨false,179990⟩⟩,
        ⟨⟨true,19877⟩,⟨true,19567⟩⟩, ⟨⟨false,2094⟩,⟨false,2266⟩⟩, ⟨⟨true,325⟩,⟨true,171⟩⟩], [
        ⟨⟨false,11248846470235⟩,⟨false,11261252903784⟩⟩,
        ⟨⟨true,1149485149430⟩,⟨true,1147257373668⟩⟩,
        ⟨⟨false,118604614870⟩,⟨false,118934268866⟩⟩,
        ⟨⟨true,12457751148⟩,⟨true,12412851960⟩⟩, ⟨⟨false,1313456114⟩,⟨false,1319309658⟩⟩,
        ⟨⟨true,141090805⟩,⟨true,140346976⟩⟩, ⟨⟨false,15126606⟩,⟨false,15219690⟩⟩,
        ⟨⟨true,1654374⟩,⟨true,1642765⟩⟩, ⟨⟨false,179559⟩,⟨false,181087⟩⟩,
        ⟨⟨true,19995⟩,⟨true,19685⟩⟩, ⟨⟨false,2109⟩,⟨false,2283⟩⟩, ⟨⟨true,326⟩,⟨true,172⟩⟩,
        ⟨⟨true,35⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12599257000333⟩,⟨false,12612691903063⟩⟩, [
        ⟨⟨false,12536835469108⟩,⟨false,12550292821458⟩⟩,
        ⟨⟨true,1235867709447⟩,⟨true,1233471435539⟩⟩,
        ⟨⟨false,124311385103⟩,⟨false,124659078714⟩⟩,
        ⟨⟨true,12828992861⟩,⟨true,12782437754⟩⟩, ⟨⟨false,1336392328⟩,⟨false,1342383946⟩⟩,
        ⟨⟨true,142402692⟩,⟨true,141648302⟩⟩, ⟨⟨false,15185038⟩,⟨false,15278866⟩⟩,
        ⟨⟨true,1654939⟩,⟨true,1643259⟩⟩, ⟨⟨false,179171⟩,⟨false,180752⟩⟩,
        ⟨⟨true,19952⟩,⟨true,19594⟩⟩, ⟨⟨false,2078⟩,⟨false,2298⟩⟩, ⟨⟨true,357⟩,⟨true,155⟩⟩], [
        ⟨⟨false,12599257000333⟩,⟨false,12612691903063⟩⟩,
        ⟨⟨true,1242290014428⟩,⟨true,1239890402710⟩⟩,
        ⟨⟨false,124982519728⟩,⟨false,125331145015⟩⟩,
        ⟨⟨true,12900292027⟩,⟨true,12853576818⟩⟩, ⟨⟨false,1344018954⟩,⟨false,1350034305⟩⟩,
        ⟨⟨true,143231355⟩,⟨true,142473686⟩⟩, ⟨⟨false,15275069⟩,⟨false,15369335⟩⟩,
        ⟨⟨true,1664887⟩,⟨true,1653145⟩⟩, ⟨⟨false,180264⟩,⟨false,181850⟩⟩,
        ⟨⟨true,20070⟩,⟨true,19712⟩⟩, ⟨⟨false,2093⟩,⟨false,2315⟩⟩, ⟨⟨true,358⟩,⟨true,156⟩⟩,
        ⟨⟨true,51⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13426771234427⟩,⟨false,13440713700539⟩⟩, [
        ⟨⟨false,13363137009878⟩,⟨false,13377103868650⟩⟩,
        ⟨⟨true,1280514297867⟩,⟨true,1278031745215⟩⟩,
        ⟨⟨false,126729029728⟩,⟨false,127084690740⟩⟩,
        ⟨⟨true,12961555889⟩,⟨true,12914381285⟩⟩, ⟨⟨false,1343633972⟩,⟨false,1349670054⟩⟩,
        ⟨⟨true,142805362⟩,⟨true,142047895⟩⟩, ⟨⟨false,15207189⟩,⟨false,15301250⟩⟩,
        ⟨⟨true,1656211⟩,⟨true,1644472⟩⟩, ⟨⟨false,179217⟩,⟨false,180848⟩⟩,
        ⟨⟨true,19984⟩,⟨true,19578⟩⟩, ⟨⟨false,2062⟩,⟨false,2330⟩⟩, ⟨⟨true,389⟩,⟨true,139⟩⟩], [
        ⟨⟨false,13426771234427⟩,⟨false,13440713700539⟩⟩,
        ⟨⟨true,1287002773037⟩,⟨true,1284516895524⟩⟩,
        ⟨⟨false,127403796792⟩,⟨false,127760394021⟩⟩,
        ⟨⟨true,13033056044⟩,⟨true,12985720798⟩⟩, ⟨⟨false,1351271717⟩,⟨false,1357331575⟩⟩,
        ⟨⟨true,143634648⟩,⟨true,142873898⟩⟩, ⟨⟨false,15297254⟩,⟨false,15391753⟩⟩,
        ⟨⟨true,1666161⟩,⟨true,1654358⟩⟩, ⟨⟨false,180310⟩,⟨false,181946⟩⟩,
        ⟨⟨true,20102⟩,⟨true,19696⟩⟩, ⟨⟨false,2077⟩,⟨false,2347⟩⟩, ⟨⟨true,390⟩,⟨true,140⟩⟩,
        ⟨⟨true,67⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13929365124508⟩,⟨false,13943541394678⟩⟩, [
        ⟨⟨false,13865339655054⟩,⟨false,13879541232926⟩⟩,
        ⟨⟨true,1300231133043⟩,⟨true,1297705590660⟩⟩,
        ⟨⟨false,127508740138⟩,⟨false,127867495830⟩⟩,
        ⟨⟨true,12992980136⟩,⟨true,12945623688⟩⟩, ⟨⟨false,1344898741⟩,⟨false,1350944641⟩⟩,
        ⟨⟨true,142857572⟩,⟨true,142099571⟩⟩, ⟨⟨false,15209299⟩,⟨false,15303427⟩⟩,
        ⟨⟨true,1656325⟩,⟨true,1644536⟩⟩, ⟨⟨false,179201⟩,⟨false,180880⟩⟩,
        ⟨⟨true,20016⟩,⟨true,19562⟩⟩, ⟨⟨false,2046⟩,⟨false,2362⟩⟩, ⟨⟨true,421⟩,⟨true,123⟩⟩], [
        ⟨⟨false,13929365124508⟩,⟨false,13943541394678⟩⟩,
        ⟨⟨true,1306735277716⟩,⟨true,1304206417684⟩⟩,
        ⟨⟨false,128184141838⟩,⟨false,128543834682⟩⟩,
        ⟨⟨true,13064506320⟩,⟨true,13016989134⟩⟩, ⟨⟨false,1352537551⟩,⟨false,1358607243⟩⟩,
        ⟨⟨true,143686904⟩,⟨true,142925618⟩⟩, ⟨⟨false,15299365⟩,⟨false,15393932⟩⟩,
        ⟨⟨true,1666275⟩,⟨true,1654422⟩⟩, ⟨⟨false,180294⟩,⟨false,181978⟩⟩,
        ⟨⟨true,20134⟩,⟨true,19680⟩⟩, ⟨⟨false,2061⟩,⟨false,2379⟩⟩, ⟨⟨true,422⟩,⟨true,124⟩⟩,
        ⟨⟨true,83⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14231910842112⟩,⟨false,14246183050880⟩⟩, [
        ⟨⟨false,14167792608889⟩,⟨false,14182090468836⟩⟩,
        ⟨⟨true,1307613881981⟩,⟨true,1305066825184⟩⟩,
        ⟨⟨false,127693371766⟩,⟨false,128053169495⟩⟩,
        ⟨⟨true,12997776189⟩,⟨true,12950379361⟩⟩, ⟨⟨false,1345024061⟩,⟨false,1351071430⟩⟩,
        ⟨⟨true,142861008⟩,⟨true,142102921⟩⟩, ⟨⟨false,15209366⟩,⟨false,15303544⟩⟩,
        ⟨⟨true,1656357⟩,⟨true,1644520⟩⟩, ⟨⟨false,179185⟩,⟨false,180912⟩⟩,
        ⟨⟨true,20048⟩,⟨true,19546⟩⟩, ⟨⟨false,2030⟩,⟨false,2394⟩⟩, ⟨⟨true,453⟩,⟨true,107⟩⟩], [
        ⟨⟨false,14231910842112⟩,⟨false,14246183050880⟩⟩,
        ⟨⟨true,1314120414132⟩,⟨true,1311570041410⟩⟩,
        ⟨⟨false,128368836432⟩,⟨false,128729571458⟩⟩,
        ⟨⟨true,13069304073⟩,⟨true,13021746499⟩⟩, ⟨⟨false,1352662917⟩,⟨false,1358734080⟩⟩,
        ⟨⟨true,143690342⟩,⟨true,142928969⟩⟩, ⟨⟨false,15299432⟩,⟨false,15394050⟩⟩,
        ⟨⟨true,1666307⟩,⟨true,1654406⟩⟩, ⟨⟨false,180278⟩,⟨false,182010⟩⟩,
        ⟨⟨true,20166⟩,⟨true,19664⟩⟩, ⟨⟨false,2045⟩,⟨false,2411⟩⟩, ⟨⟨true,454⟩,⟨true,108⟩⟩,
        ⟨⟨true,99⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14412419022270⟩,⟨false,14426721752807⟩⟩, [
        ⟨⟨false,14348291039806⟩,⟨false,14362619492009⟩⟩,
        ⟨⟨true,1309324802943⟩,⟨true,1306766729064⟩⟩,
        ⟨⟨false,127712681231⟩,⟨false,128072714465⟩⟩,
        ⟨⟨true,12998021972⟩,⟨true,12950620734⟩⟩, ⟨⟨false,1345027230⟩,⟨false,1351074713⟩⟩,
        ⟨⟨true,142861081⟩,⟨true,142102943⟩⟩, ⟨⟨false,15209350⟩,⟨false,15303576⟩⟩,
        ⟨⟨true,1656389⟩,⟨true,1644504⟩⟩, ⟨⟨false,179169⟩,⟨false,180944⟩⟩,
        ⟨⟨true,20080⟩,⟨true,19530⟩⟩, ⟨⟨false,2014⟩,⟨false,2426⟩⟩, ⟨⟨true,485⟩,⟨true,91⟩⟩], [
        ⟨⟨false,14412419022270⟩,⟨false,14426721752807⟩⟩,
        ⟨⟨true,1315831456881⟩,⟨true,1313270067085⟩⟩,
        ⟨⟨false,128388147505⟩,⟨false,128749118048⟩⟩,
        ⟨⟨true,13069549879⟩,⟨true,13021987897⟩⟩, ⟨⟨false,1352666087⟩,⟨false,1358737363⟩⟩,
        ⟨⟨true,143690415⟩,⟨true,142928991⟩⟩, ⟨⟨false,15299416⟩,⟨false,15394082⟩⟩,
        ⟨⟨true,1666339⟩,⟨true,1654390⟩⟩, ⟨⟨false,180262⟩,⟨false,182042⟩⟩,
        ⟨⟨true,20198⟩,⟨true,19648⟩⟩, ⟨⟨false,2029⟩,⟨false,2443⟩⟩, ⟨⟨true,486⟩,⟨true,92⟩⟩,
        ⟨⟨true,115⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14519153504198⟩,⟨false,14533473282525⟩⟩, [
        ⟨⟨false,14455022867847⟩,⟨false,14469368396246⟩⟩,
        ⟨⟨true,1308734638824⟩,⟨true,1306170255804⟩⟩,
        ⟨⟨false,127717921489⟩,⟨false,128078032707⟩⟩,
        ⟨⟨true,12997969579⟩,⟨true,12950567200⟩⟩, ⟨⟨false,1345027774⟩,⟨false,1351075317⟩⟩,
        ⟨⟨true,142861094⟩,⟨true,142102908⟩⟩, ⟨⟨false,15209334⟩,⟨false,15303608⟩⟩,
        ⟨⟨true,1656406⟩,⟨true,1644473⟩⟩, ⟨⟨false,179153⟩,⟨false,180976⟩⟩,
        ⟨⟨true,20097⟩,⟨true,19499⟩⟩, ⟨⟨false,1998⟩,⟨false,2458⟩⟩, ⟨⟨true,502⟩,⟨true,60⟩⟩], [
        ⟨⟨false,14519153504198⟩,⟨false,14533473282525⟩⟩,
        ⟨⟨true,1315241266160⟩,⟨true,1312673567466⟩⟩,
        ⟨⟨false,128393388049⟩,⟨false,128754436576⟩⟩,
        ⟨⟨true,13069497484⟩,⟨true,13021934358⟩⟩, ⟨⟨false,1352666631⟩,⟨false,1358737967⟩⟩,
        ⟨⟨true,143690428⟩,⟨true,142928956⟩⟩, ⟨⟨false,15299400⟩,⟨false,15394114⟩⟩,
        ⟨⟨true,1666356⟩,⟨true,1654359⟩⟩, ⟨⟨false,180246⟩,⟨false,182074⟩⟩,
        ⟨⟨true,20215⟩,⟨true,19617⟩⟩, ⟨⟨false,2013⟩,⟨false,2475⟩⟩, ⟨⟨true,503⟩,⟨true,61⟩⟩,
        ⟨⟨true,131⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14581700755533⟩,⟨false,14596040441124⟩⟩, [
        ⟨⟨false,14517556162595⟩,⟨false,14531921671150⟩⟩,
        ⟨⟨true,1307445343265⟩,⟨true,1304876819763⟩⟩,
        ⟨⟨false,127745678333⟩,⟨false,128105949217⟩⟩,
        ⟨⟨true,12997348064⟩,⟨true,12949940382⟩⟩, ⟨⟨false,1345042163⟩,⟨false,1351089904⟩⟩,
        ⟨⟨true,142860773⟩,⟨true,142102537⟩⟩, ⟨⟨false,15209321⟩,⟨false,15303643⟩⟩,
        ⟨⟨true,1656422⟩,⟨true,1644441⟩⟩, ⟨⟨false,179137⟩,⟨false,181008⟩⟩,
        ⟨⟨true,20113⟩,⟨true,19467⟩⟩, ⟨⟨false,1982⟩,⟨false,2490⟩⟩, ⟨⟨true,518⟩,⟨true,28⟩⟩], [
        ⟨⟨false,14581700755533⟩,⟨false,14596040441124⟩⟩,
        ⟨⟨true,1313951658053⟩,⟨true,1311379819725⟩⟩,
        ⟨⟨false,128421152139⟩,⟨false,128782360333⟩⟩,
        ⟨⟨true,13068875797⟩,⟨true,13021307366⟩⟩, ⟨⟨false,1352681025⟩,⟨false,1358752558⟩⟩,
        ⟨⟨true,143690107⟩,⟨true,142928585⟩⟩, ⟨⟨false,15299387⟩,⟨false,15394149⟩⟩,
        ⟨⟨true,1666372⟩,⟨true,1654327⟩⟩, ⟨⟨false,180230⟩,⟨false,182106⟩⟩,
        ⟨⟨true,20231⟩,⟨true,19585⟩⟩, ⟨⟨false,1997⟩,⟨false,2507⟩⟩, ⟨⟨true,519⟩,⟨true,29⟩⟩,
        ⟨⟨true,147⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14618028865289⟩,⟨false,14632386039863⟩⟩, [
        ⟨⟨false,14553860588449⟩,⟨false,14568243659558⟩⟩,
        ⟨⟨true,1306146059538⟩,⟨true,1303574701113⟩⟩,
        ⟨⟨false,127792863883⟩,⟨false,128153319594⟩⟩,
        ⟨⟨true,12995609565⟩,⟨true,12948192231⟩⟩, ⟨⟨false,1345107088⟩,⟨false,1351155338⟩⟩,
        ⟨⟨true,142858338⟩,⟨true,142100032⟩⟩, ⟨⟨false,15209389⟩,⟨false,15303761⟩⟩,
        ⟨⟨true,1656438⟩,⟨true,1644409⟩⟩, ⟨⟨false,179121⟩,⟨false,181040⟩⟩,
        ⟨⟨true,20129⟩,⟨true,19435⟩⟩, ⟨⟨false,1966⟩,⟨false,2522⟩⟩, ⟨⟨true,534⟩,⟨false,4⟩⟩], [
        ⟨⟨false,14618028865289⟩,⟨false,14632386039863⟩⟩,
        ⟨⟨true,1312651501792⟩,⟨true,1310076829674⟩⟩,
        ⟨⟨false,128468370286⟩,⟨false,128829763315⟩⟩,
        ⟨⟨true,13067136064⟩,⟨true,13019557978⟩⟩, ⟨⟨false,1352745998⟩,⟨false,1358818040⟩⟩,
        ⟨⟨true,143687672⟩,⟨true,142926078⟩⟩, ⟨⟨false,15299455⟩,⟨false,15394267⟩⟩,
        ⟨⟨true,1666388⟩,⟨true,1654295⟩⟩, ⟨⟨false,180214⟩,⟨false,182138⟩⟩,
        ⟨⟨true,20247⟩,⟨true,19553⟩⟩, ⟨⟨false,1981⟩,⟨false,2539⟩⟩, ⟨⟨true,535⟩,⟨false,3⟩⟩,
        ⟨⟨true,163⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14638941485979⟩,⟨false,14653312235960⟩⟩, [
        ⟨⟨false,14574745715354⟩,⟨false,14589142418680⟩⟩,
        ⟨⟨true,1305080056847⟩,⟨true,1302506713439⟩⟩,
        ⟨⟨false,127847669952⟩,⟨false,128208300854⟩⟩,
        ⟨⟨true,12992771185⟩,⟨true,12945341142⟩⟩, ⟨⟨false,1345255131⟩,⟨false,1351304264⟩⟩,
        ⟨⟨true,142850583⟩,⟨true,142092178⟩⟩, ⟨⟨false,15209776⟩,⟨false,15304199⟩⟩,
        ⟨⟨true,1656440⟩,⟨true,1644363⟩⟩, ⟨⟨false,179105⟩,⟨false,181072⟩⟩,
        ⟨⟨true,20145⟩,⟨true,19403⟩⟩, ⟨⟨false,1950⟩,⟨false,2554⟩⟩, ⟨⟨true,550⟩,⟨false,36⟩⟩], [
        ⟨⟨false,14638941485979⟩,⟨false,14653312235960⟩⟩,
        ⟨⟨true,1311584075265⟩,⟨true,1309007419155⟩⟩,
        ⟨⟨false,128523250628⟩,⟨false,128884818890⟩⟩,
        ⟨⟨true,13064293782⟩,⟨true,13016702979⟩⟩, ⟨⟨false,1352894247⟩,⟨false,1358967172⟩⟩,
        ⟨⟨true,143679907⟩,⟨true,142918212⟩⟩, ⟨⟨false,15299843⟩,⟨false,15394706⟩⟩,
        ⟨⟨true,1666390⟩,⟨true,1654249⟩⟩, ⟨⟨false,180198⟩,⟨false,182170⟩⟩,
        ⟨⟨true,20263⟩,⟨true,19521⟩⟩, ⟨⟨false,1965⟩,⟨false,2571⟩⟩, ⟨⟨true,551⟩,⟨false,35⟩⟩,
        ⟨⟨true,179⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14650873265115⟩,⟨false,14665253816743⟩⟩, [
        ⟨⟨false,14586651070164⟩,⟨false,14601057612203⟩⟩,
        ⟨⟨true,1304289850600⟩,⟨true,1301715086298⟩⟩,
        ⟨⟨false,127900346552⟩,⟨false,128261128536⟩⟩,
        ⟨⟨true,12989244274⟩,⟨true,12941800324⟩⟩, ⟨⟨false,1345492292⟩,⟨false,1351542637⟩⟩,
        ⟨⟨true,142834588⟩,⟨true,142076040⟩⟩, ⟨⟨false,15210837⟩,⟨false,15305319⟩⟩,
        ⟨⟨true,1656390⟩,⟨true,1644265⟩⟩, ⟨⟨false,179089⟩,⟨false,181104⟩⟩,
        ⟨⟨true,20161⟩,⟨true,19371⟩⟩, ⟨⟨false,1934⟩,⟨false,2586⟩⟩, ⟨⟨true,566⟩,⟨false,68⟩⟩], [
        ⟨⟨false,14650873265115⟩,⟨false,14665253816743⟩⟩,
        ⟨⟨true,1310792099756⟩,⟨true,1308214023398⟩⟩,
        ⟨⟨false,128576046202⟩,⟨false,128937765638⟩⟩,
        ⟨⟨true,13060758833⟩,⟨true,13013154113⟩⟩, ⟨⟨false,1353131953⟩,⟨false,1359206090⟩⟩,
        ⟨⟨true,143663873⟩,⟨true,142902037⟩⟩, ⟨⟨false,15300907⟩,⟨false,15395827⟩⟩,
        ⟨⟨true,1666340⟩,⟨true,1654151⟩⟩, ⟨⟨false,180182⟩,⟨false,182202⟩⟩,
        ⟨⟨true,20279⟩,⟨true,19489⟩⟩, ⟨⟨false,1949⟩,⟨false,2603⟩⟩, ⟨⟨true,567⟩,⟨false,67⟩⟩,
        ⟨⟨true,195⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14657620611967⟩,⟨false,14672007900102⟩⟩, [
        ⟨⟨false,14593375781585⟩,⟨false,14607789080779⟩⟩,
        ⟨⟨true,1303739859640⟩,⟨true,1301164083214⟩⟩,
        ⟨⟨false,127945458577⟩,⟨false,128306363407⟩⟩,
        ⟨⟨true,12985533319⟩,⟨true,12938075794⟩⟩, ⟨⟨false,1345798442⟩,⟨false,1351850211⟩⟩,
        ⟨⟨true,142809280⟩,⟨true,142050547⟩⟩, ⟨⟨false,15212915⟩,⟨false,15307459⟩⟩,
        ⟨⟨true,1656238⟩,⟨true,1644065⟩⟩, ⟨⟨false,179079⟩,⟨false,181142⟩⟩,
        ⟨⟨true,20177⟩,⟨true,19339⟩⟩, ⟨⟨false,1918⟩,⟨false,2618⟩⟩, ⟨⟨true,582⟩,⟨false,100⟩⟩], [
        ⟨⟨false,14657620611967⟩,⟨false,14672007900102⟩⟩,
        ⟨⟨true,1310240246716⟩,⟨true,1307661158297⟩⟩,
        ⟨⟨false,128621311852⟩,⟨false,128983154277⟩⟩,
        ⟨⟨true,13057035163⟩,⟨true,13009416848⟩⟩, ⟨⟨false,1353439156⟩,⟨false,1359514724⟩⟩,
        ⟨⟨true,143638476⟩,⟨true,142876454⟩⟩, ⟨⟨false,15302994⟩,⟨false,15397974⟩⟩,
        ⟨⟨true,1666188⟩,⟨true,1653950⟩⟩, ⟨⟨false,180172⟩,⟨false,182240⟩⟩,
        ⟨⟨true,20295⟩,⟨true,19457⟩⟩, ⟨⟨false,1933⟩,⟨false,2635⟩⟩, ⟨⟨true,583⟩,⟨false,99⟩⟩,
        ⟨⟨true,211⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14661402354422⟩,⟨false,14675794104680⟩⟩, [
        ⟨⟨false,14597139606905⟩,⟨false,14611557377512⟩⟩,
        ⟨⟨true,1303373720681⟩,⟨true,1300797236600⟩⟩,
        ⟨⟨false,127981149852⟩,⟨false,128342150875⟩⟩,
        ⟨⟨true,12982046978⟩,⟨true,12934577164⟩⟩, ⟨⟨false,1346139690⟩,⟨false,1352192969⟩⟩,
        ⟨⟨true,142775828⟩,⟨true,142016877⟩⟩, ⟨⟨false,15216182⟩,⟨false,15310793⟩⟩,
        ⟨⟨true,1655938⟩,⟨true,1643715⟩⟩, ⟨⟨false,179087⟩,⟨false,181198⟩⟩,
        ⟨⟨true,20193⟩,⟨true,19307⟩⟩, ⟨⟨false,1902⟩,⟨false,2650⟩⟩, ⟨⟨true,598⟩,⟨false,132⟩⟩], [
        ⟨⟨false,14661402354422⟩,⟨false,14675794104680⟩⟩,
        ⟨⟨true,1309872357538⟩,⟨true,1307292561017⟩⟩,
        ⟨⟨false,128657174450⟩,⟨false,129019113249⟩⟩,
        ⟨⟨true,13053532021⟩,⟨true,13005901378⟩⟩, ⟨⟨false,1353782057⟩,⟨false,1359859138⟩⟩,
        ⟨⟨true,143604863⟩,⟨true,142842620⟩⟩, ⟨⟨false,15306275⟩,⟨false,15401324⟩⟩,
        ⟨⟨true,1665887⟩,⟨true,1653598⟩⟩, ⟨⟨false,180180⟩,⟨false,182296⟩⟩,
        ⟨⟨true,20311⟩,⟨true,19425⟩⟩, ⟨⟨false,1917⟩,⟨false,2667⟩⟩, ⟨⟨true,599⟩,⟨false,131⟩⟩,
        ⟨⟨true,227⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14663503141043⟩,⟨false,14677897761049⟩⟩, [
        ⟨⟨false,14599227019033⟩,⟨false,14613647661769⟩⟩,
        ⟨⟨true,1303138158691⟩,⟨true,1300561190347⟩⟩,
        ⟨⟨false,128007774096⟩,⟨false,128368848313⟩⟩,
        ⟨⟨true,12979033134⟩,⟨true,12931552820⟩⟩, ⟨⟨false,1346481373⟩,⟨false,1352536130⟩⟩,
        ⟨⟨true,142737047⟩,⟨true,141977858⟩⟩, ⟨⟨false,15220571⟩,⟨false,15315257⟩⟩,
        ⟨⟨true,1655459⟩,⟨true,1643185⟩⟩, ⟨⟨false,179120⟩,⟨false,181280⟩⟩,
        ⟨⟨true,20209⟩,⟨true,19275⟩⟩, ⟨⟨false,1886⟩,⟨false,2682⟩⟩, ⟨⟨true,614⟩,⟨false,164⟩⟩], [
        ⟨⟨false,14663503141043⟩,⟨false,14677897761049⟩⟩,
        ⟨⟨true,1309635281527⟩,⟨true,1307054999950⟩⟩,
        ⟨⟨false,128683970356⟩,⟨false,129045982557⟩⟩,
        ⟨⟨true,13050498685⟩,⟨true,13002857501⟩⟩, ⟨⟨false,1354125957⟩,⟨false,1360204520⟩⟩,
        ⟨⟨true,143565833⟩,⟨true,142803351⟩⟩, ⟨⟨false,15310695⟩,⟨false,15405813⟩⟩,
        ⟨⟨true,1665405⟩,⟨true,1653065⟩⟩, ⟨⟨false,180213⟩,⟨false,182379⟩⟩,
        ⟨⟨true,20327⟩,⟨true,19393⟩⟩, ⟨⟨false,1901⟩,⟨false,2699⟩⟩, ⟨⟨true,615⟩,⟨false,163⟩⟩,
        ⟨⟨true,243⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,500670473362⟩,⟨true,490853405257⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,500670473362⟩,⟨true,490853405257⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z30B1
