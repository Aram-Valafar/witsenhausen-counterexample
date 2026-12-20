import Discharge.CalEarly.P3Z71D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z71B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z71D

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

private def midA : Iv := ⟨⟨false,22625770444022⟩,⟨false,22627808333462⟩⟩
private def halfA : Iv := ⟨⟨false,4013259442159⟩,⟨false,4013322627377⟩⟩
private def midB : Iv := ⟨⟨false,30705542557299⟩,⟨false,30706593094628⟩⟩
private def halfB : Iv := ⟨⟨false,4065462133788⟩,⟨false,4066512671117⟩⟩
private def midDiff : Iv := ⟨⟨true,8079772113279⟩,⟨true,8078784761163⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139176006467⟩,⟨true,4139121356437⟩⟩,
    ⟨⟨false,132021158730⟩,⟨false,132022081368⟩⟩, ⟨⟨false,1177112525⟩,⟨false,1177203349⟩⟩,
    ⟨⟨true,13616503⟩,⟨true,13616379⟩⟩, ⟨⟨true,1045300⟩,⟨true,1045208⟩⟩,
    ⟨⟨false,10915⟩,⟨false,10919⟩⟩, ⟨⟨false,1357⟩,⟨false,1360⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139122379302⟩,⟨false,4139175019472⟩⟩,
    ⟨⟨false,129119517798⟩,⟨false,129155516500⟩⟩, ⟨⟨false,1405879764⟩,⟨false,1406548120⟩⟩,
    ⟨⟨true,11510746⟩,⟨true,11498282⟩⟩, ⟨⟨true,1215174⟩,⟨true,1213921⟩⟩,
    ⟨⟨false,4463⟩,⟨false,4485⟩⟩, ⟨⟨false,1790⟩,⟨false,1798⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1825002017256⟩,⟨false,1825601893591⟩⟩, [
        ⟨⟨false,1813540957125⟩,⟨false,1814146641617⟩⟩,
        ⟨⟨true,203498539170⟩,⟨true,203333441869⟩⟩,
        ⟨⟨false,22829002601⟩,⟨false,22858682377⟩⟩, ⟨⟨true,2571207857⟩,⟨true,2566591843⟩⟩,
        ⟨⟨false,288943256⟩,⟨false,289609952⟩⟩, ⟨⟨true,32664316⟩,⟨true,32572218⟩⟩,
        ⟨⟨false,3676650⟩,⟨false,3689021⟩⟩, ⟨⟨true,417183⟩,⟨true,415535⟩⟩,
        ⟨⟨false,47010⟩,⟨false,47252⟩⟩, ⟨⟨true,5378⟩,⟨true,5306⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1825002017256⟩,⟨false,1825601893591⟩⟩,
        ⟨⟨true,204787069456⟩,⟨true,204621982490⟩⟩,
        ⟨⟨false,22974065833⟩,⟨false,23003818264⟩⟩, ⟨⟨true,2587577475⟩,⟨true,2582944783⟩⟩,
        ⟨⟨false,290789148⟩,⟨false,291458699⟩⟩, ⟨⟨true,32873383⟩,⟨true,32780847⟩⟩,
        ⟨⟨false,3700255⟩,⟨false,3712698⟩⟩, ⟨⟨true,419872⟩,⟨true,418209⟩⟩,
        ⟨⟨false,47315⟩,⟨false,47557⟩⟩, ⟨⟨true,5414⟩,⟨true,5340⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,95⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3154145047972⟩,⟨false,3155131325506⟩⟩, [
        ⟨⟨false,3136350365540⟩,⟨false,3137346647643⟩⟩,
        ⟨⟨true,332713227083⟩,⟨true,332439178699⟩⟩,
        ⟨⟨false,35452754944⟩,⟨false,35500180952⟩⟩, ⟨⟨true,3810225020⟩,⟨true,3803159242⟩⟩,
        ⟨⟨false,410288743⟩,⟨false,411267320⟩⟩, ⟨⟨true,44630921⟩,⟨true,44500950⟩⟩,
        ⟨⟨false,4851310⟩,⟨false,4868164⟩⟩, ⟨⟨true,533587⟩,⟨true,531389⟩⟩,
        ⟨⟨false,58439⟩,⟨false,58781⟩⟩, ⟨⟨true,6542⟩,⟨true,6415⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3154145047972⟩,⟨false,3155131325506⟩⟩,
        ⟨⟨true,334622122346⟩,⟨true,334348137885⟩⟩,
        ⟨⟨false,35658700887⟩,⟨false,35706230176⟩⟩, ⟨⟨true,3832586315⟩,⟨true,3825497240⟩⟩,
        ⟨⟨false,412724015⟩,⟨false,413706461⟩⟩, ⟨⟨true,44898266⟩,⟨true,44767714⟩⟩,
        ⟨⟨false,4880659⟩,⟨false,4897604⟩⟩, ⟨⟨true,536843⟩,⟨true,534632⟩⟩,
        ⟨⟨false,58801⟩,⟨false,59141⟩⟩, ⟨⟨true,6583⟩,⟨true,6453⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,131⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4114134036067⟩,⟨false,4115362976847⟩⟩, [
        ⟨⟨false,4093025094990⟩,⟨false,4094266889105⟩⟩,
        ⟨⟨true,412198222937⟩,⟨true,411852597915⟩⟩,
        ⟨⟨false,42061696051⟩,⟨false,42119458595⟩⟩, ⟨⟨true,4362858384⟩,⟨true,4354554736⟩⟩,
        ⟨⟨false,456406664⟩,⟨false,457521054⟩⟩, ⟨⟨true,48511716⟩,⟨true,48367547⟩⟩,
        ⟨⟨false,5176245⟩,⟨false,5194568⟩⟩, ⟨⟨true,561118⟩,⟨true,558747⟩⟩,
        ⟨⟨false,60729⟩,⟨false,61131⟩⟩, ⟨⟨true,6763⟩,⟨true,6587⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4114134036067⟩,⟨false,4115362976847⟩⟩,
        ⟨⟨true,414383585643⟩,⟨true,414038073382⟩⟩,
        ⟨⟨false,42290769582⟩,⟨false,42348647537⟩⟩, ⟨⟨true,4387161163⟩,⟨true,4378831812⟩⟩,
        ⟨⟨false,459004901⟩,⟨false,460123482⟩⟩, ⟨⟨true,48792823⟩,⟨true,48648041⟩⟩,
        ⟨⟨false,5206754⟩,⟨false,5225169⟩⟩, ⟨⟨true,564472⟩,⟨true,562086⟩⟩,
        ⟨⟨false,61095⟩,⟨false,61496⟩⟩, ⟨⟨true,6807⟩,⟨true,6625⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,163⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4801751577082⟩,⟨false,4803128277704⟩⟩, [
        ⟨⟨false,4779029826540⟩,⟨false,4780421193972⟩⟩,
        ⟨⟨true,459133894936⟩,⟨true,458741325290⟩⟩,
        ⟨⟨false,45278752333⟩,⟨false,45342338084⟩⟩, ⟨⟨true,4584991901⟩,⟨true,4576102235⟩⟩,
        ⟨⟨false,471719493⟩,⟨false,472887604⟩⟩, ⟨⟨true,49578543⟩,⟨true,49429673⟩⟩,
        ⟨⟨false,5250155⟩,⟨false,5268903⟩⟩, ⟨⟨true,566332⟩,⟨true,563888⟩⟩,
        ⟨⟨false,61067⟩,⟨false,61520⟩⟩, ⟨⟨true,6812⟩,⟨true,6588⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4801751577082⟩,⟨false,4803128277704⟩⟩,
        ⟨⟨true,461430295171⟩,⟨true,461037869924⟩⟩,
        ⟨⟨false,45515502747⟩,⟨false,45579208360⟩⟩, ⟨⟨true,4609827958⟩,⟨true,4600911802⟩⟩,
        ⟨⟨false,474354792⟩,⟨false,475527180⟩⟩, ⟨⟨true,49862244⟩,⟨true,49712757⟩⟩,
        ⟨⟨false,5280845⟩,⟨false,5299688⟩⟩, ⟨⟨true,569701⟩,⟨true,567241⟩⟩,
        ⟨⟨false,61434⟩,⟨false,61885⟩⟩, ⟨⟨true,6856⟩,⟨true,6626⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,195⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5290194480931⟩,⟨false,5291657657060⟩⟩, [
        ⟨⟨false,5266765324397⟩,⟨false,5268244235016⟩⟩,
        ⟨⟨true,485317970699⟩,⟨true,484894592289⟩⟩,
        ⟨⟨false,46689884821⟩,⟨false,46756597676⟩⟩, ⟨⟨true,4661845136⟩,⟨true,4652703142⟩⟩,
        ⟨⟨false,475901950⟩,⟨false,477088542⟩⟩, ⟨⟨true,49809483⟩,⟨true,49659303⟩⟩,
        ⟨⟨false,5262816⟩,⟨false,5281682⟩⟩, ⟨⟨true,567064⟩,⟨true,564567⟩⟩,
        ⟨⟨false,61082⟩,⟨false,61583⟩⟩, ⟨⟨true,6844⟩,⟨true,6572⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5290194480931⟩,⟨false,5291657657060⟩⟩,
        ⟨⟨true,487652755173⟩,⟨true,487229537276⟩⟩,
        ⟨⟨false,46928731934⟩,⟨false,46995566125⟩⟩, ⟨⟨true,4686796534⟩,⟨true,4677627831⟩⟩,
        ⟨⟨false,478543605⟩,⟨false,479734494⟩⟩, ⟨⟨true,50093539⟩,⟨true,49942740⟩⟩,
        ⟨⟨false,5293524⟩,⟨false,5312485⟩⟩, ⟨⟨true,570434⟩,⟨true,567923⟩⟩,
        ⟨⟨false,61449⟩,⟨false,61948⟩⟩, ⟨⟨true,6888⟩,⟨true,6610⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,227⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5634280338917⟩,⟨false,5635791427879⟩⟩, [
        ⟨⟨false,5610588168425⟩,⟨false,5612115555166⟩⟩,
        ⟨⟨true,498686975407⟩,⟨true,498243302765⟩⟩,
        ⟨⟨false,47214361679⟩,⟨false,47282630265⟩⟩, ⟨⟨true,4682780710⟩,⟨true,4673545339⟩⟩,
        ⟨⟨false,476739066⟩,⟨false,477930759⟩⟩, ⟨⟨true,49843719⟩,⟨true,49693244⟩⟩,
        ⟨⟨false,5264184⟩,⟨false,5283107⟩⟩, ⟨⟨true,567147⟩,⟨true,564600⟩⟩,
        ⟨⟨false,61066⟩,⟨false,61615⟩⟩, ⟨⟨true,6876⟩,⟨true,6556⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5634280338917⟩,⟨false,5635791427879⟩⟩,
        ⟨⟨true,501032205472⟩,⟨true,500588699535⟩⟩,
        ⟨⟨false,47453628587⟩,⟨false,47522018936⟩⟩, ⟨⟨true,4707749177⟩,⟨true,4698487058⟩⟩,
        ⟨⟨false,479381418⟩,⟨false,480577412⟩⟩, ⟨⟨true,50127802⟩,⟨true,49976712⟩⟩,
        ⟨⟨false,5294893⟩,⟨false,5313913⟩⟩, ⟨⟨true,570517⟩,⟨true,567956⟩⟩,
        ⟨⟨false,61433⟩,⟨false,61980⟩⟩, ⟨⟨true,6920⟩,⟨true,6594⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,259⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5874664585327⟩,⟨false,5876200072637⟩⟩, [
        ⟨⟨false,5850900949053⟩,⟨false,5852452978256⟩⟩,
        ⟨⟨true,504457986520⟩,⟨true,504000853323⟩⟩,
        ⟨⟨false,47356691446⟩,⟨false,47425628099⟩⟩, ⟨⟨true,4686424462⟩,⟨true,4677163122⟩⟩,
        ⟨⟨false,476833248⟩,⟨false,478025897⟩⟩, ⟨⟨true,49846274⟩,⟨true,49695728⟩⟩,
        ⟨⟨false,5264227⟩,⟨false,5283199⟩⟩, ⟨⟨true,567179⟩,⟨true,564584⟩⟩,
        ⟨⟨false,61050⟩,⟨false,61647⟩⟩, ⟨⟨true,6908⟩,⟨true,6540⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5874664585327⟩,⟨false,5876200072637⟩⟩,
        ⟨⟨true,506805031572⟩,⟨true,506348066489⟩⟩,
        ⟨⟨false,47596005645⟩,⟨false,47665064156⟩⟩, ⟨⟨true,4711394193⟩,⟨true,4702106094⟩⟩,
        ⟨⟨false,479475636⟩,⟨false,480672586⟩⟩, ⟨⟨true,50130358⟩,⟨true,49979198⟩⟩,
        ⟨⟨false,5294936⟩,⟨false,5314005⟩⟩, ⟨⟨true,570549⟩,⟨true,567940⟩⟩,
        ⟨⟨false,61417⟩,⟨false,62012⟩⟩, ⟨⟨true,6952⟩,⟨true,6578⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,291⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6041209486803⟩,⟨false,6042755598805⟩⟩, [
        ⟨⟨false,6017437458887⟩,⟨false,6019000170484⟩⟩,
        ⟨⟨true,505969971982⟩,⟨true,505503823363⟩⟩,
        ⟨⟨false,47373322491⟩,⟨false,47442446930⟩⟩, ⟨⟨true,4686631600⟩,⟨true,4677366805⟩⟩,
        ⟨⟨false,476835873⟩,⟨false,478028621⟩⟩, ⟨⟨true,49846338⟩,⟨true,49695743⟩⟩,
        ⟨⟨false,5264211⟩,⟨false,5283231⟩⟩, ⟨⟨true,567211⟩,⟨true,564568⟩⟩,
        ⟨⟨false,61034⟩,⟨false,61679⟩⟩, ⟨⟨true,6940⟩,⟨true,6524⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6041209486803⟩,⟨false,6042755598805⟩⟩,
        ⟨⟨true,508317119737⟩,⟨true,507851139240⟩⟩,
        ⟨⟨false,47612638021⟩,⟨false,47681884326⟩⟩, ⟨⟨true,4711601347⟩,⟨true,4702309794⟩⟩,
        ⟨⟨false,479478262⟩,⟨false,480675310⟩⟩, ⟨⟨true,50130422⟩,⟨true,49979213⟩⟩,
        ⟨⟨false,5294920⟩,⟨false,5314037⟩⟩, ⟨⟨true,570581⟩,⟨true,567924⟩⟩,
        ⟨⟨false,61401⟩,⟨false,62044⟩⟩, ⟨⟨true,6984⟩,⟨true,6562⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,323⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6155638128679⟩,⟨false,6157191498552⟩⟩, [
        ⟨⟨false,6131862993936⟩,⟨false,6133432992217⟩⟩,
        ⟨⟨true,505292247024⟩,⟨true,504819976121⟩⟩,
        ⟨⟨false,47379466194⟩,⟨false,47448672604⟩⟩, ⟨⟨true,4686568795⟩,⟨true,4677302760⟩⟩,
        ⟨⟨false,476836542⟩,⟨false,478029352⟩⟩, ⟨⟨true,49846351⟩,⟨true,49695708⟩⟩,
        ⟨⟨false,5264195⟩,⟨false,5283263⟩⟩, ⟨⟨true,567228⟩,⟨true,564537⟩⟩,
        ⟨⟨false,61018⟩,⟨false,61711⟩⟩, ⟨⟨true,6957⟩,⟨true,6493⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6155638128679⟩,⟨false,6157191498552⟩⟩,
        ⟨⟨true,507639362923⟩,⟨true,507167260428⟩⟩,
        ⟨⟨false,47618782070⟩,⟨false,47688110350⟩⟩, ⟨⟨true,4711538536⟩,⟨true,4702245745⟩⟩,
        ⟨⟨false,479478931⟩,⟨false,480676041⟩⟩, ⟨⟨true,50130435⟩,⟨true,49979178⟩⟩,
        ⟨⟨false,5294904⟩,⟨false,5314069⟩⟩, ⟨⟨true,570598⟩,⟨true,567893⟩⟩,
        ⟨⟨false,61385⟩,⟨false,62076⟩⟩, ⟨⟨true,7001⟩,⟨true,6531⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,340⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6233605895409⟩,⟨false,6235167491976⟩⟩, [
        ⟨⟨false,6209812767615⟩,⟨false,6211391073286⟩⟩,
        ⟨⟨true,503655981244⟩,⟨true,503179489220⟩⟩,
        ⟨⟨false,47415282555⟩,⟨false,47484657453⟩⟩, ⟨⟨true,4685754690⟩,⟨true,4676482782⟩⟩,
        ⟨⟨false,476855655⟩,⟨false,478048680⟩⟩, ⟨⟨true,49845911⟩,⟨true,49695216⟩⟩,
        ⟨⟨false,5264185⟩,⟨false,5283301⟩⟩, ⟨⟨true,567244⟩,⟨true,564505⟩⟩,
        ⟨⟨false,61002⟩,⟨false,61743⟩⟩, ⟨⟨true,6973⟩,⟨true,6461⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6233605895409⟩,⟨false,6235167491976⟩⟩,
        ⟨⟨true,506002688030⟩,⟨true,505526365484⟩⟩,
        ⟨⟨false,47654608047⟩,⟨false,47724104804⟩⟩, ⟨⟨true,4710724198⟩,⟨true,4701425531⟩⟩,
        ⟨⟨false,479498051⟩,⟨false,480695374⟩⟩, ⟨⟨true,50129995⟩,⟨true,49978686⟩⟩,
        ⟨⟨false,5294894⟩,⟨false,5314107⟩⟩, ⟨⟨true,570614⟩,⟨true,567861⟩⟩,
        ⟨⟨false,61369⟩,⟨false,62108⟩⟩, ⟨⟨true,7017⟩,⟨true,6499⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,356⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6286290235703⟩,⟨false,6287859624893⟩⟩, [
        ⟨⟨false,6262462142773⟩,⟨false,6264048334870⟩⟩,
        ⟨⟨true,501753973060⟩,⟨true,501274534229⟩⟩,
        ⟨⟨false,47484993587⟩,⟨false,47554570426⟩⟩, ⟨⟨true,4683163583⟩,⟨true,4673880662⟩⟩,
        ⟨⟨false,476953244⟩,⟨false,478146864⟩⟩, ⟨⟨true,49842209⟩,⟨true,49691443⟩⟩,
        ⟨⟨false,5264306⟩,⟨false,5283470⟩⟩, ⟨⟨true,567260⟩,⟨true,564473⟩⟩,
        ⟨⟨false,60986⟩,⟨false,61775⟩⟩, ⟨⟨true,6989⟩,⟨true,6429⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6286290235703⟩,⟨false,6287859624893⟩⟩,
        ⟨⟨true,504099380211⟩,⟨true,503620112581⟩⟩,
        ⟨⟨false,47724368044⟩,⟨false,47794066737⟩⟩, ⟨⟨true,4708131225⟩,⟨true,4698821540⟩⟩,
        ⟨⟨false,479595711⟩,⟨false,480793634⟩⟩, ⟨⟨true,50126290⟩,⟨true,49974910⟩⟩,
        ⟨⟨false,5295015⟩,⟨false,5314276⟩⟩, ⟨⟨true,570630⟩,⟨true,567829⟩⟩,
        ⟨⟨false,61353⟩,⟨false,62140⟩⟩, ⟨⟨true,7033⟩,⟨true,6467⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,372⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6321595063479⟩,⟨false,6323171182472⟩⟩, [
        ⟨⟨false,6297720067872⟩,⟨false,6299313076359⟩⟩,
        ⟨⟨true,499944319411⟩,⟨true,499462801141⟩⟩,
        ⟨⟨false,47578548345⟩,⟨false,47648325187⟩⟩, ⟨⟨true,4678292138⟩,⟨true,4668994264⟩⟩,
        ⟨⟨false,477208673⟩,⟨false,478403354⟩⟩, ⟨⟨true,49828747⟩,⟨true,49677865⟩⟩,
        ⟨⟨false,5265001⟩,⟨false,5284215⟩⟩, ⟨⟨true,567245⟩,⟨true,564410⟩⟩,
        ⟨⟨false,60970⟩,⟨false,61807⟩⟩, ⟨⟨true,7005⟩,⟨true,6397⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6321595063479⟩,⟨false,6323171182472⟩⟩,
        ⟨⟨true,502287284418⟩,⟨true,501805939339⟩⟩,
        ⟨⟨false,47818050870⟩,⟨false,47887949568⟩⟩, ⟨⟨true,4703253021⟩,⟨true,4693928375⟩⟩,
        ⟨⟨false,479851497⟩,⟨false,481050486⟩⟩, ⟨⟨true,50112808⟩,⟨true,49961312⟩⟩,
        ⟨⟨false,5295711⟩,⟨false,5315021⟩⟩, ⟨⟨true,570615⟩,⟨true,567766⟩⟩,
        ⟨⟨false,61337⟩,⟨false,62172⟩⟩, ⟨⟨true,7049⟩,⟨true,6435⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,388⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6345057480348⟩,⟨false,6346639081077⟩⟩, [
        ⟨⟨false,6321130216444⟩,⟨false,6322728777520⟩⟩,
        ⟨⟨true,498385409249⟩,⟨true,497902411637⟩⟩,
        ⟨⟨false,47682805656⟩,⟨false,47752762629⟩⟩, ⟨⟨true,4671289271⟩,⟨true,4661974079⟩⟩,
        ⟨⟨false,477681055⟩,⟨false,478877283⟩⟩, ⟨⟨true,49796769⟩,⟨true,49645715⟩⟩,
        ⟨⟨false,5267153⟩,⟨false,5286426⟩⟩, ⟨⟨true,567121⟩,⟨true,564236⟩⟩,
        ⟨⟨false,60956⟩,⟨false,61841⟩⟩, ⟨⟨true,7021⟩,⟨true,6365⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6345057480348⟩,⟨false,6346639081077⟩⟩,
        ⟨⟨true,500724863533⟩,⟨true,500242041014⟩⟩,
        ⟨⟨false,47922545017⟩,⟨false,47992623875⟩⟩, ⟨⟨true,4696234110⟩,⟨true,4686892134⟩⟩,
        ⟨⟨false,480324972⟩,⟨false,481525509⟩⟩, ⟨⟨true,50080755⟩,⟨true,49929085⟩⟩,
        ⟨⟨false,5297869⟩,⟨false,5317237⟩⟩, ⟨⟨true,570491⟩,⟨true,567591⟩⟩,
        ⟨⟨false,61323⟩,⟨false,62206⟩⟩, ⟨⟨true,7065⟩,⟨true,6403⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,404⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6360520613451⟩,⟨false,6362106496990⟩⟩, [
        ⟨⟨false,6336541336956⟩,⟨false,6338144234187⟩⟩,
        ⟨⟨true,497122929776⟩,⟨true,496638864134⟩⟩,
        ⟨⟨false,47786523789⟩,⟨false,47856634251⟩⟩, ⟨⟨true,4662743669⟩,⟨true,4653410539⟩⟩,
        ⟨⟨false,478387173⟩,⟨false,479585330⟩⟩, ⟨⟨true,49738277⟩,⟨true,49586984⟩⟩,
        ⟨⟨false,5271993⟩,⟨false,5291330⟩⟩, ⟨⟨true,566740⟩,⟨true,563803⟩⟩,
        ⟨⟨false,60966⟩,⟨false,61899⟩⟩, ⟨⟨true,7037⟩,⟨true,6333⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6360520613451⟩,⟨false,6362106496990⟩⟩,
        ⟨⟨true,499458098560⟩,⟨true,498974209773⟩⟩,
        ⟨⟨false,48026617261⟩,⟨false,48096849688⟩⟩, ⟨⟨true,4687659165⟩,⟨true,4678299224⟩⟩,
        ⟨⟨false,481033527⟩,⟨false,482235998⟩⟩, ⟨⟨true,50022062⟩,⟨true,49870151⟩⟩,
        ⟨⟨false,5302726⟩,⟨false,5322160⟩⟩, ⟨⟨true,570110⟩,⟨true,567157⟩⟩,
        ⟨⟨false,61333⟩,⟨false,62264⟩⟩, ⟨⟨true,7081⟩,⟨true,6371⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,420⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6370627289339⟩,⟨false,6372216413180⟩⟩, [
        ⟨⟨false,6346600124700⟩,⟨false,6348206299768⟩⟩,
        ⟨⟨true,496144094107⟩,⟨true,495659244125⟩⟩,
        ⟨⟨false,47881970578⟩,⟨false,47952207132⟩⟩, ⟨⟨true,4653417403⟩,⟨true,4644066990⟩⟩,
        ⟨⟨false,479300340⟩,⟨false,480500676⟩⟩, ⟨⟨true,49648704⟩,⟨true,49497108⟩⟩,
        ⟨⟨false,5280776⟩,⟨false,5300192⟩⟩, ⟨⟨true,565894⟩,⟨true,562907⟩⟩,
        ⟨⟨false,61027⟩,⟨false,62008⟩⟩, ⟨⟨true,7053⟩,⟨true,6301⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6370627289339⟩,⟨false,6372216413180⟩⟩,
        ⟨⟨true,498474583555⟩,⟨true,497989911727⟩⟩,
        ⟨⟨false,48122522217⟩,⟨false,48192880862⟩⟩, ⟨⟨true,4678287945⟩,⟨true,4668910687⟩⟩,
        ⟨⟨false,481951115⟩,⟨false,483155766⟩⟩, ⟨⟨true,49932052⟩,⟨true,49779835⟩⟩,
        ⟨⟨false,5311553⟩,⟨false,5331067⟩⟩, ⟨⟨true,569261⟩,⟨true,566259⟩⟩,
        ⟨⟨false,61394⟩,⟨false,62374⟩⟩, ⟨⟨true,7097⟩,⟨true,6339⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,436⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6377178254332⟩,⟨false,6378769766408⟩⟩, [
        ⟨⟨false,6353109468714⟩,⟨false,6354718056760⟩⟩,
        ⟨⟨true,495410065789⟩,⟨true,494924642257⟩⟩,
        ⟨⟨false,47964870983⟩,⟨false,48035208306⟩⟩, ⟨⟨true,4644040318⟩,⟨true,4634674136⟩⟩,
        ⟨⟨false,480362643⟩,⟨false,481565285⟩⟩, ⟨⟨true,49528189⟩,⟨true,49376239⟩⟩,
        ⟨⟨false,5294448⟩,⟨false,5313955⟩⟩, ⟨⟨true,564359⟩,⟨true,561319⟩⟩,
        ⟨⟨false,61181⟩,⟨false,62210⟩⟩, ⟨⟨true,7057⟩,⟨true,6257⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6377178254332⟩,⟨false,6378769766408⟩⟩,
        ⟨⟨true,497735847254⟩,⟨true,497250602633⟩⟩,
        ⟨⟨false,48205955978⟩,⟨false,48276415572⟩⟩, ⟨⟨true,4668850342⟩,⟨true,4659457268⟩⟩,
        ⟨⟨false,483020296⟩,⟨false,484227260⟩⟩, ⟨⟨true,49810754⟩,⟨true,49658181⟩⟩,
        ⟨⟨false,5325316⟩,⟨false,5344918⟩⟩, ⟨⟨true,567717⟩,⟨true,564658⟩⟩,
        ⟨⟨false,61548⟩,⟨false,62577⟩⟩, ⟨⟨true,7101⟩,⟨true,6295⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,452⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5234797958074⟩,⟨false,5241102641860⟩⟩, [
        ⟨⟨false,5203368994369⟩,⟨false,5209678393145⟩⟩,
        ⟨⟨true,571367318118⟩,⟨true,570240423224⟩⟩,
        ⟨⟨false,62577264510⟩,⟨false,62749376985⟩⟩, ⟨⟨true,6900605546⟩,⟨true,6876295355⟩⟩,
        ⟨⟨false,756597960⟩,⟨false,759874938⟩⟩, ⟨⟨true,83785103⟩,⟨true,83356786⟩⟩,
        ⟨⟨false,9195449⟩,⟨false,9250256⟩⟩, ⟨⟨true,1022585⟩,⟨true,1015656⟩⟩,
        ⟨⟨false,112304⟩,⟨false,113202⟩⟩, ⟨⟨true,12565⟩,⟨true,12414⟩⟩,
        ⟨⟨false,1353⟩,⟨false,1417⟩⟩, ⟨⟨true,182⟩,⟨true,126⟩⟩], [
        ⟨⟨false,5234797958074⟩,⟨false,5241102641860⟩⟩,
        ⟨⟨true,574823099784⟩,⟨true,573694017909⟩⟩,
        ⟨⟨false,62957266086⟩,⟨false,63129920852⟩⟩, ⟨⟨true,6942565279⟩,⟨true,6918161665⟩⟩,
        ⟨⟨false,761216458⟩,⟨false,764507511⟩⟩, ⟨⟨true,84297211⟩,⟨true,83866919⟩⟩,
        ⟨⟨false,9251870⟩,⟨false,9306935⟩⟩, ⟨⟨true,1028865⟩,⟨true,1021905⟩⟩,
        ⟨⟨false,112998⟩,⟨false,113897⟩⟩, ⟨⟨true,12643⟩,⟨true,12493⟩⟩,
        ⟨⟨false,1362⟩,⟨false,1427⟩⟩, ⟨⟨true,185⟩,⟨true,127⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8552208279011⟩,⟨false,8562015524888⟩⟩, [
        ⟨⟨false,8505637714952⟩,⟨false,8515455790961⟩⟩,
        ⟨⟨true,887302710913⟩,⟨true,885578514000⟩⟩,
        ⟨⟨false,92743407713⟩,⟨false,92998163541⟩⟩, ⟨⟨true,9801908603⟩,⟨true,9767194061⟩⟩,
        ⟨⟨false,1034124554⟩,⟨false,1038642796⟩⟩, ⟨⟨true,110616580⟩,⟨true,110045175⟩⟩,
        ⟨⟨false,11766261⟩,⟨false,11837203⟩⟩, ⟨⟨true,1272434⟩,⟨true,1263688⟩⟩,
        ⟨⟨false,136259⟩,⟨false,137387⟩⟩, ⟨⟨true,14931⟩,⟨true,14710⟩⟩,
        ⟨⟨false,1551⟩,⟨false,1670⟩⟩, ⟨⟨true,230⟩,⟨true,121⟩⟩], [
        ⟨⟨false,8552208279011⟩,⟨false,8562015524888⟩⟩,
        ⟨⟨true,892210220583⟩,⟨true,890483177883⟩⟩,
        ⟨⟨false,93262713157⟩,⟨false,93518195930⟩⟩, ⟨⟨true,9857294245⟩,⟨true,9822456658⟩⟩,
        ⟨⟨false,1040033493⟩,⟨false,1044569825⟩⟩, ⟨⟨true,111253700⟩,⟨true,110679815⟩⟩,
        ⟨⟨false,11834715⟩,⟨false,11905976⟩⟩, ⟨⟨true,1279888⟩,⟨true,1271102⟩⟩,
        ⟨⟨false,137066⟩,⟨false,138195⟩⟩, ⟨⟨true,15022⟩,⟨true,14800⟩⟩,
        ⟨⟨false,1561⟩,⟨false,1681⟩⟩, ⟨⟨true,233⟩,⟨true,123⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10636647082412⟩,⟨false,10648345570302⟩⟩, [
        ⟨⟨false,10583168193521⟩,⟨false,10594882328678⟩⟩,
        ⟨⟨true,1056536917282⟩,⟨true,1054502168899⟩⟩,
        ⟨⟨false,106512970338⟩,⟨false,106806042669⟩⟩,
        ⟨⟨true,10931296058⟩,⟨true,10892366910⟩⟩, ⟨⟨false,1126289920⟩,⟨false,1131243925⟩⟩,
        ⟨⟨true,118227294⟩,⟨true,117612500⟩⟩, ⟨⟨false,12389004⟩,⟨false,12464185⟩⟩,
        ⟨⟨true,1324215⟩,⟨true,1315040⟩⟩, ⟨⟨false,140483⟩,⟨false,141694⟩⟩,
        ⟨⟨true,15312⟩,⟨true,15036⟩⟩, ⟨⟨false,1555⟩,⟨false,1723⟩⟩, ⟨⟨true,262⟩,⟨true,105⟩⟩], [
        ⟨⟨false,10636647082412⟩,⟨false,10648345570302⟩⟩,
        ⟨⟨true,1062009090692⟩,⟨true,1059971346916⟩⟩,
        ⟨⟨false,107078516701⟩,⟨false,107372373576⟩⟩,
        ⟨⟨true,10990486915⟩,⟨true,10951426195⟩⟩, ⟨⟨false,1132511313⟩,⟨false,1137484429⟩⟩,
        ⟨⟨true,118890295⟩,⟨true,118272915⟩⟩, ⟨⟨false,12459589⟩,⟨false,12535100⟩⟩,
        ⟨⟨true,1331847⟩,⟨true,1322626⟩⟩, ⟨⟨false,141303⟩,⟨false,142517⟩⟩,
        ⟨⟨true,15403⟩,⟨true,15127⟩⟩, ⟨⟨false,1565⟩,⟨false,1734⟩⟩, ⟨⟨true,265⟩,⟨true,107⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11935230332496⟩,⟨false,11947914298539⟩⟩, [
        ⟨⟨false,11878819319654⟩,⟨false,11891522043419⟩⟩,
        ⟨⟨true,1143564189918⟩,⟨true,1141370595773⟩⟩,
        ⟨⟨false,112358862339⟩,⟨false,112669007268⟩⟩,
        ⟨⟨true,11327729748⟩,⟨true,11287205859⟩⟩, ⟨⟨false,1153052560⟩,⟨false,1158145347⟩⟩,
        ⟨⟨true,120059141⟩,⟨true,119432740⟩⟩, ⟨⟨false,12513205⟩,⟨false,12589357⟩⟩,
        ⟨⟨true,1332815⟩,⟨true,1323525⟩⟩, ⟨⟨false,141042⟩,⟨false,142308⟩⟩,
        ⟨⟨true,15377⟩,⟨true,15051⟩⟩, ⟨⟨false,1539⟩,⟨false,1755⟩⟩, ⟨⟨true,294⟩,⟨true,89⟩⟩], [
        ⟨⟨false,11935230332496⟩,⟨false,11947914298539⟩⟩,
        ⟨⟨true,1149234415415⟩,⟨true,1147037814227⟩⟩,
        ⟨⟨false,112937832201⟩,⟨false,113248777830⟩⟩,
        ⟨⟨true,11387835777⟩,⟨true,11347178145⟩⟩, ⟨⟨false,1159336261⟩,⟨false,1164448375⟩⟩,
        ⟨⟨true,120726428⟩,⟨true,120097422⟩⟩, ⟨⟨false,12584085⟩,⟨false,12660566⟩⟩,
        ⟨⟨true,1340465⟩,⟨true,1331130⟩⟩, ⟨⟨false,141864⟩,⟨false,143132⟩⟩,
        ⟨⟨true,15468⟩,⟨true,15142⟩⟩, ⟨⟨false,1549⟩,⟨false,1766⟩⟩, ⟨⟨true,297⟩,⟨true,91⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12737353634410⟩,⟨false,12750527320359⟩⟩, [
        ⟨⟨false,12679820038342⟩,⟨false,12693014208108⟩⟩,
        ⟨⟨true,1185857542223⟩,⟨true,1183583898089⟩⟩,
        ⟨⟨false,114597095117⟩,⟨false,114914445413⟩⟩,
        ⟨⟨true,11447653028⟩,⟨true,11406582056⟩⟩, ⟨⟨false,1159455638⟩,⟨false,1164586797⟩⟩,
        ⟨⟨true,120407038⟩,⟨true,119778037⟩⟩, ⟨⟨false,12531907⟩,⟨false,12608261⟩⟩,
        ⟨⟨true,1333867⟩,⟨true,1324521⟩⟩, ⟨⟨false,141072⟩,⟨false,142388⟩⟩,
        ⟨⟨true,15409⟩,⟨true,15035⟩⟩, ⟨⟨false,1523⟩,⟨false,1787⟩⟩, ⟨⟨true,326⟩,⟨true,73⟩⟩], [
        ⟨⟨false,12737353634410⟩,⟨false,12750527320359⟩⟩,
        ⟨⟨true,1191587630801⟩,⟨true,1189310989650⟩⟩,
        ⟨⟨false,115179276459⟩,⟨false,115497431441⟩⟩,
        ⟨⟨true,11507932717⟩,⟨true,11466727535⟩⟩, ⟨⟨false,1165748731⟩,⟨false,1170899252⟩⟩,
        ⟨⟨true,121074837⟩,⟨true,120443232⟩⟩, ⟨⟨false,12602815⟩,⟨false,12679497⟩⟩,
        ⟨⟨true,1341519⟩,⟨true,1332129⟩⟩, ⟨⟨false,141894⟩,⟨false,143212⟩⟩,
        ⟨⟨true,15500⟩,⟨true,15126⟩⟩, ⟨⟨false,1533⟩,⟨false,1798⟩⟩, ⟨⟨true,329⟩,⟨true,75⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13228604305382⟩,⟨false,13242005067829⟩⟩, [
        ⟨⟨false,13170705710233⟩,⟨false,13184127776186⟩⟩,
        ⟨⟨true,1204685594574⟩,⟨true,1202371945269⟩⟩,
        ⟨⟨false,115324586565⟩,⟨false,115644746192⟩⟩,
        ⟨⟨true,11476295149⟩,⟨true,11435062897⟩⟩, ⟨⟨false,1160582171⟩,⟨false,1165721851⟩⟩,
        ⟨⟨true,120452467⟩,⟨true,119823007⟩⟩, ⟨⟨false,12533696⟩,⟨false,12610114⟩⟩,
        ⟨⟨true,1333966⟩,⟨true,1324571⟩⟩, ⟨⟨false,141056⟩,⟨false,142420⟩⟩,
        ⟨⟨true,15441⟩,⟨true,15019⟩⟩, ⟨⟨false,1507⟩,⟨false,1819⟩⟩, ⟨⟨true,358⟩,⟨true,57⟩⟩], [
        ⟨⟨false,13228604305382⟩,⟨false,13242005067829⟩⟩,
        ⟨⟨true,1210429966507⟩,⟨true,1208113326174⟩⟩,
        ⟨⟨false,115907333113⟩,⟨false,116228298257⟩⟩,
        ⟨⟨true,11536597487⟩,⟨true,11495230946⟩⟩, ⟨⟨false,1166876173⟩,⟨false,1172035219⟩⟩,
        ⟨⟨true,121120303⟩,⟨true,120488241⟩⟩, ⟨⟨false,12604607⟩,⟨false,12681353⟩⟩,
        ⟨⟨true,1341618⟩,⟨true,1332179⟩⟩, ⟨⟨false,141878⟩,⟨false,143244⟩⟩,
        ⟨⟨true,15532⟩,⟨true,15110⟩⟩, ⟨⟨false,1517⟩,⟨false,1830⟩⟩, ⟨⟨true,361⟩,⟨true,59⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13526906100390⟩,⟨false,13540400536625⟩⟩, [
        ⟨⟨false,13468920302342⟩,⟨false,13482436351556⟩⟩,
        ⟨⟨true,1211792942324⟩,⟨true,1209459222059⟩⟩,
        ⟨⟨false,115498179886⟩,⟨false,115819289210⟩⟩,
        ⟨⟨true,11480698057⟩,⟨true,11439429819⟩⟩, ⟨⟨false,1160694569⟩,⟨false,1165835531⟩⟩,
        ⟨⟨true,120455480⟩,⟨true,119825936⟩⟩, ⟨⟨false,12533750⟩,⟨false,12610218⟩⟩,
        ⟨⟨true,1333998⟩,⟨true,1324555⟩⟩, ⟨⟨false,141040⟩,⟨false,142452⟩⟩,
        ⟨⟨true,15473⟩,⟨true,15003⟩⟩, ⟨⟨false,1491⟩,⟨false,1851⟩⟩, ⟨⟨true,390⟩,⟨true,41⟩⟩], [
        ⟨⟨false,13526906100390⟩,⟨false,13540400536625⟩⟩,
        ⟨⟨true,1217539506359⟩,⟨true,1215202796497⟩⟩,
        ⟨⟨false,116080982894⟩,⟨false,116402897870⟩⟩,
        ⟨⟨true,11541001885⟩,⟨true,11499599353⟩⟩, ⟨⟨false,1166988609⟩,⟨false,1172148940⟩⟩,
        ⟨⟨true,121123316⟩,⟨true,120491170⟩⟩, ⟨⟨false,12604661⟩,⟨false,12681457⟩⟩,
        ⟨⟨true,1341650⟩,⟨true,1332163⟩⟩, ⟨⟨false,141862⟩,⟨false,143276⟩⟩,
        ⟨⟨true,15564⟩,⟨true,15094⟩⟩, ⟨⟨false,1501⟩,⟨false,1862⟩⟩, ⟨⟨true,393⟩,⟨true,43⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13706503176605⟩,⟨false,13720027403552⟩⟩, [
        ⟨⟨false,13648508160576⟩,⟨false,13662054063880⟩⟩,
        ⟨⟨true,1213451299464⟩,⟨true,1211107272778⟩⟩,
        ⟨⟨false,115516443867⟩,⟨false,115837769003⟩⟩,
        ⟨⟨true,11480924839⟩,⟨true,11439652641⟩⟩, ⟨⟨false,1160697422⟩,⟨false,1165838491⟩⟩,
        ⟨⟨true,120455546⟩,⟨true,119825954⟩⟩, ⟨⟨false,12533734⟩,⟨false,12610250⟩⟩,
        ⟨⟨true,1334030⟩,⟨true,1324539⟩⟩, ⟨⟨false,141024⟩,⟨false,142484⟩⟩,
        ⟨⟨true,15505⟩,⟨true,14987⟩⟩, ⟨⟨false,1475⟩,⟨false,1883⟩⟩, ⟨⟨true,422⟩,⟨true,25⟩⟩], [
        ⟨⟨false,13706503176605⟩,⟨false,13720027403552⟩⟩,
        ⟨⟨true,1219197975912⟩,⟨true,1216850959610⟩⟩,
        ⟨⟨false,116099248323⟩,⟨false,116421379120⟩⟩,
        ⟨⟨true,11541228686⟩,⟨true,11499822194⟩⟩, ⟨⟨false,1166991463⟩,⟨false,1172151900⟩⟩,
        ⟨⟨true,121123382⟩,⟨true,120491188⟩⟩, ⟨⟨false,12604645⟩,⟨false,12681489⟩⟩,
        ⟨⟨true,1341682⟩,⟨true,1332147⟩⟩, ⟨⟨false,141846⟩,⟨false,143308⟩⟩,
        ⟨⟨true,15596⟩,⟨true,15078⟩⟩, ⟨⟨false,1485⟩,⟨false,1894⟩⟩, ⟨⟨true,425⟩,⟨true,27⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13813705256838⟩,⟨false,13827246266543⟩⟩, [
        ⟨⟨false,13755707674539⟩,⟨false,13769270386711⟩⟩,
        ⟨⟨true,1212868237146⟩,⟨true,1210518255202⟩⟩,
        ⟨⟨false,115521513853⟩,⟨false,115842911657⟩⟩,
        ⟨⟨true,11480875180⟩,⟨true,11439601933⟩⟩, ⟨⟨false,1160697927⟩,⟨false,1165839053⟩⟩,
        ⟨⟨true,120455561⟩,⟨true,119825921⟩⟩, ⟨⟨false,12533718⟩,⟨false,12610282⟩⟩,
        ⟨⟨true,1334047⟩,⟨true,1324508⟩⟩, ⟨⟨false,141008⟩,⟨false,142516⟩⟩,
        ⟨⟨true,15522⟩,⟨true,14956⟩⟩, ⟨⟨false,1459⟩,⟨false,1915⟩⟩, ⟨⟨true,439⟩,⟨false,6⟩⟩], [
        ⟨⟨false,13813705256838⟩,⟨false,13827246266543⟩⟩,
        ⟨⟨true,1218614888390⟩,⟨true,1216261917053⟩⟩,
        ⟨⟨false,116104318575⟩,⟨false,116426522043⟩⟩,
        ⟨⟨true,11541179024⟩,⟨true,11499771483⟩⟩, ⟨⟨false,1166991968⟩,⟨false,1172152462⟩⟩,
        ⟨⟨true,121123397⟩,⟨true,120491155⟩⟩, ⟨⟨false,12604629⟩,⟨false,12681521⟩⟩,
        ⟨⟨true,1341699⟩,⟨true,1332116⟩⟩, ⟨⟨false,141830⟩,⟨false,143340⟩⟩,
        ⟨⟨true,15613⟩,⟨true,15047⟩⟩, ⟨⟨false,1469⟩,⟨false,1926⟩⟩, ⟨⟨true,442⟩,⟨false,4⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13877145009199⟩,⟨false,13890705988886⟩⟩, [
        ⟨⟨false,13819133857816⟩,⟨false,13832716608009⟩⟩,
        ⟨⟨true,1211587707427⟩,⟨true,1209233753105⟩⟩,
        ⟨⟨false,115548505808⟩,⟨false,115870053237⟩⟩,
        ⟨⟨true,11480283505⟩,⟨true,11439005377⟩⟩, ⟨⟨false,1160711336⟩,⟨false,1165852644⟩⟩,
        ⟨⟨true,120455272⟩,⟨true,119825579⟩⟩, ⟨⟨false,12533704⟩,⟨false,12610317⟩⟩,
        ⟨⟨true,1334063⟩,⟨true,1324476⟩⟩, ⟨⟨false,140992⟩,⟨false,142548⟩⟩,
        ⟨⟨true,15538⟩,⟨true,14924⟩⟩, ⟨⟨false,1443⟩,⟨false,1947⟩⟩, ⟨⟨true,455⟩,⟨false,38⟩⟩], [
        ⟨⟨false,13877145009199⟩,⟨false,13890705988886⟩⟩,
        ⟨⟨true,1217334061185⟩,⟨true,1214977118249⟩⟩,
        ⟨⟨false,116131317280⟩,⟨false,116453670373⟩⟩,
        ⟨⟨true,11540587191⟩,⟨true,11499174768⟩⟩, ⟨⟨false,1167005379⟩,⟨false,1172166056⟩⟩,
        ⟨⟨true,121123108⟩,⟨true,120490813⟩⟩, ⟨⟨false,12604615⟩,⟨false,12681556⟩⟩,
        ⟨⟨true,1341715⟩,⟨true,1332084⟩⟩, ⟨⟨false,141814⟩,⟨false,143372⟩⟩,
        ⟨⟨true,15629⟩,⟨true,15015⟩⟩, ⟨⟨false,1453⟩,⟨false,1958⟩⟩, ⟨⟨true,458⟩,⟨false,36⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13914367846023⟩,⟨false,13927946599946⟩⟩, [
        ⟨⟨false,13856333462739⟩,⟨false,13869934056660⟩⟩,
        ⟨⟨true,1210285015158⟩,⟨true,1207928294312⟩⟩,
        ⟨⟨false,115594796898⟩,⟨false,115916520214⟩⟩,
        ⟨⟨true,11478614720⟩,⟨true,11437327612⟩⟩, ⟨⟨false,1160772311⟩,⟨false,1165914086⟩⟩,
        ⟨⟨true,120453037⟩,⟨true,119823276⟩⟩, ⟨⟨false,12533764⟩,⟨false,12610426⟩⟩,
        ⟨⟨true,1334079⟩,⟨true,1324444⟩⟩, ⟨⟨false,140976⟩,⟨false,142580⟩⟩,
        ⟨⟨true,15554⟩,⟨true,14892⟩⟩, ⟨⟨false,1427⟩,⟨false,1979⟩⟩, ⟨⟨true,471⟩,⟨false,70⟩⟩], [
        ⟨⟨false,13914367846023⟩,⟨false,13927946599946⟩⟩,
        ⟨⟨true,1216030531477⟩,⟨true,1213670823058⟩⟩,
        ⟨⟨false,116177638984⟩,⟨false,116500167969⟩⟩,
        ⟨⟨true,11538917272⟩,⟨true,11497495866⟩⟩, ⟨⟨false,1167066397⟩,⟨false,1172227540⟩⟩,
        ⟨⟨true,121120873⟩,⟨true,120488509⟩⟩, ⟨⟨false,12604675⟩,⟨false,12681665⟩⟩,
        ⟨⟨true,1341731⟩,⟨true,1332052⟩⟩, ⟨⟨false,141798⟩,⟨false,143404⟩⟩,
        ⟨⟨true,15645⟩,⟨true,14983⟩⟩, ⟨⟨false,1437⟩,⟨false,1990⟩⟩, ⟨⟨true,474⟩,⟨false,68⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13936022297137⟩,⟨false,13949615012161⟩⟩, [
        ⟨⟨false,13877960675107⟩,⟨false,13891575284335⟩⟩,
        ⟨⟨true,1209205222377⟩,⟨true,1206846532685⟩⟩,
        ⟨⟨false,115649100350⟩,⟨false,115970992998⟩⟩,
        ⟨⟨true,11475863775⟩,⟨true,11434564677⟩⟩, ⟨⟨false,1160912656⟩,⟨false,1166055250⟩⟩,
        ⟨⟨true,120445849⟩,⟨true,119815991⟩⟩, ⟨⟨false,12534112⟩,⟨false,12610828⟩⟩,
        ⟨⟨true,1334084⟩,⟨true,1324401⟩⟩, ⟨⟨false,140960⟩,⟨false,142612⟩⟩,
        ⟨⟨true,15570⟩,⟨true,14860⟩⟩, ⟨⟨false,1411⟩,⟨false,2011⟩⟩, ⟨⟨true,487⟩,⟨false,102⟩⟩], [
        ⟨⟨false,13936022297137⟩,⟨false,13949615012161⟩⟩,
        ⟨⟨true,1214949358875⟩,⟨true,1212587682507⟩⟩,
        ⟨⟨false,116232012842⟩,⟨false,116554711195⟩⟩,
        ⟨⟨true,11536162710⟩,⟨true,11494729306⟩⟩, ⟨⟨false,1167206927⟩,⟨false,1172368893⟩⟩,
        ⟨⟨true,121113673⟩,⟨true,120481215⟩⟩, ⟨⟨false,12605026⟩,⟨false,12682067⟩⟩,
        ⟨⟨true,1341736⟩,⟨true,1332009⟩⟩, ⟨⟨false,141782⟩,⟨false,143436⟩⟩,
        ⟨⟨true,15661⟩,⟨true,14951⟩⟩, ⟨⟨false,1421⟩,⟨false,2022⟩⟩, ⟨⟨true,490⟩,⟨false,100⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13948512647249⟩,⟨false,13962115559750⟩⟩, [
        ⟨⟨false,13890424568268⟩,⟨false,13904049410659⟩⟩,
        ⟨⟨true,1208396149488⟩,⟨true,1206036030823⟩⟩,
        ⟨⟨false,115701847502⟩,⟨false,116023888419⟩⟩,
        ⟨⟨true,11472409878⟩,⟨true,11431097471⟩⟩, ⟨⟨false,1161139793⟩,⟨false,1166283521⟩⟩,
        ⟨⟨true,120430870⟩,⟨true,119800877⟩⟩, ⟨⟨false,12535083⟩,⟨false,12611855⟩⟩,
        ⟨⟨true,1334042⟩,⟨true,1324310⟩⟩, ⟨⟨false,140944⟩,⟨false,142644⟩⟩,
        ⟨⟨true,15586⟩,⟨true,14828⟩⟩, ⟨⟨false,1395⟩,⟨false,2043⟩⟩, ⟨⟨true,503⟩,⟨false,134⟩⟩], [
        ⟨⟨false,13948512647249⟩,⟨false,13962115559750⟩⟩,
        ⟨⟨true,1214138553536⟩,⟨true,1211775448784⟩⟩,
        ⟨⟨false,116284873928⟩,⟨false,116607720634⟩⟩,
        ⟨⟨true,11532701285⟩,⟨true,11491254563⟩⟩, ⟨⟨false,1167434562⟩,⟨false,1172597664⟩⟩,
        ⟨⟨true,121098661⟩,⟨true,120466065⟩⟩, ⟨⟨false,12605999⟩,⟨false,12683096⟩⟩,
        ⟨⟨true,1341694⟩,⟨true,1331918⟩⟩, ⟨⟨false,141766⟩,⟨false,143468⟩⟩,
        ⟨⟨true,15677⟩,⟨true,14919⟩⟩, ⟨⟨false,1405⟩,⟨false,2054⟩⟩, ⟨⟨true,506⟩,⟨false,132⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13955655830043⟩,⟨false,13969265833081⟩⟩, [
        ⟨⟨false,13897544836325⟩,⟨false,13911176789240⟩⟩,
        ⟨⟨true,1207826699070⟩,⟨true,1205465547578⟩⟩,
        ⟨⟨false,115747521501⟩,⟨false,116069684779⟩⟩,
        ⟨⟨true,11468735880⟩,⟨true,11427410281⟩⟩, ⟨⟨false,1161436181⟩,⟨false,1166581262⟩⟩,
        ⟨⟨true,120406914⟩,⟨true,119776745⟩⟩, ⟨⟨false,12537004⟩,⟨false,12613838⟩⟩,
        ⟨⟨true,1333908⟩,⟨true,1324125⟩⟩, ⟨⟨false,140932⟩,⟨false,142680⟩⟩,
        ⟨⟨true,15602⟩,⟨true,14796⟩⟩, ⟨⟨false,1379⟩,⟨false,2075⟩⟩, ⟨⟨true,519⟩,⟨false,166⟩⟩], [
        ⟨⟨false,13955655830043⟩,⟨false,13969265833081⟩⟩,
        ⟨⟨true,1213567259800⟩,⟨true,1211203122249⟩⟩,
        ⟨⟨false,116330696631⟩,⟨false,116653665836⟩⟩,
        ⟨⟨true,11529015256⟩,⟨true,11487555318⟩⟩, ⟨⟨false,1167731925⟩,⟨false,1172896384⟩⟩,
        ⟨⟨true,121074623⟩,⟨true,120441851⟩⟩, ⟨⟨false,12607927⟩,⟨false,12685083⟩⟩,
        ⟨⟨true,1341559⟩,⟨true,1331733⟩⟩, ⟨⟨false,141754⟩,⟨false,143504⟩⟩,
        ⟨⟨true,15693⟩,⟨true,14887⟩⟩, ⟨⟨false,1389⟩,⟨false,2086⟩⟩, ⟨⟨true,522⟩,⟨false,164⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13959706236745⟩,⟨false,13973320992258⟩⟩, [
        ⟨⟨false,13901576895776⟩,⟨false,13915213610123⟩⟩,
        ⟨⟨true,1207443189209⟩,⟨true,1205081305356⟩⟩,
        ⟨⟨false,115784074677⟩,⟨false,116106335077⟩⟩,
        ⟨⟨true,11465244763⟩,⟨true,11423907038⟩⟩, ⟨⟨false,1161770296⟩,⟨false,1166916832⟩⟩,
        ⟨⟨true,120374892⟩,⟨true,119744515⟩⟩, ⟨⟨false,12540060⟩,⟨false,12616960⟩⟩,
        ⟨⟨true,1333635⟩,⟨true,1323802⟩⟩, ⟨⟨false,140937⟩,⟨false,142733⟩⟩,
        ⟨⟨true,15618⟩,⟨true,14764⟩⟩, ⟨⟨false,1363⟩,⟨false,2107⟩⟩, ⟨⟨true,535⟩,⟨false,198⟩⟩], [
        ⟨⟨false,13959706236745⟩,⟨false,13973320992258⟩⟩,
        ⟨⟨true,1213181997561⟩,⟨true,1210817127181⟩⟩,
        ⟨⟨false,116367417527⟩,⟨false,116690484029⟩⟩,
        ⟨⟨true,11525508053⟩,⟨true,11484035962⟩⟩, ⟨⟨false,1168067587⟩,⟨false,1173233504⟩⟩,
        ⟨⟨true,121042452⟩,⟨true,120409470⟩⟩, ⟨⟨false,12610997⟩,⟨false,12688220⟩⟩,
        ⟨⟨true,1341284⟩,⟨true,1331410⟩⟩, ⟨⟨false,141759⟩,⟨false,143557⟩⟩,
        ⟨⟨true,15709⟩,⟨true,14855⟩⟩, ⟨⟨false,1373⟩,⟨false,2118⟩⟩, ⟨⟨true,538⟩,⟨false,196⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13961983405515⟩,⟨false,13975601254647⟩⟩, [
        ⟨⟨false,13903840205518⟩,⟨false,13917480015642⟩⟩,
        ⟨⟨true,1207193478095⟩,⟨true,1204831086123⟩⟩,
        ⟨⟨false,115811668162⟩,⟨false,116134003485⟩⟩,
        ⟨⟨true,11462190926⟩,⟨true,11420842699⟩⟩, ⟨⟨false,1162108786⟩,⟨false,1167256765⟩⟩,
        ⟨⟨true,120337335⟩,⟨true,119706727⟩⟩, ⟨⟨false,12544214⟩,⟨false,12621187⟩⟩,
        ⟨⟨true,1333194⟩,⟨true,1323310⟩⟩, ⟨⟨false,140964⟩,⟨false,142808⟩⟩,
        ⟨⟨true,15634⟩,⟨true,14732⟩⟩, ⟨⟨false,1347⟩,⟨false,2139⟩⟩, ⟨⟨true,551⟩,⟨false,230⟩⟩], [
        ⟨⟨false,13961983405515⟩,⟨false,13975601254647⟩⟩,
        ⟨⟨true,1212930752595⟩,⟨true,1210565373282⟩⟩,
        ⟨⟨false,116395181036⟩,⟨false,116718322669⟩⟩,
        ⟨⟨true,11522435341⟩,⟨true,11480952711⟩⟩, ⟨⟨false,1168408175⟩,⟨false,1173575540⟩⟩,
        ⟨⟨true,121004661⟩,⟨true,120371449⟩⟩, ⟨⟨false,12615179⟩,⟨false,12692471⟩⟩,
        ⟨⟨true,1340839⟩,⟨true,1330915⟩⟩, ⟨⟨false,141786⟩,⟨false,143633⟩⟩,
        ⟨⟨true,15725⟩,⟨true,14823⟩⟩, ⟨⟨false,1357⟩,⟨false,2150⟩⟩, ⟨⟨true,554⟩,⟨false,228⟩⟩,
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
        (hz : (⟨⟨false,304329111260⟩,⟨false,314146179365⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,304329111260⟩,⟨false,314146179365⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z71B1
