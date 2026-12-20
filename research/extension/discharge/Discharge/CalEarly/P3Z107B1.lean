import Discharge.CalEarly.P3Z107D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z107B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z107D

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

private def midA : Iv := ⟨⟨false,22772579417762⟩,⟨false,22774619596893⟩⟩
private def halfA : Iv := ⟨⟨false,4017819288867⟩,⟨false,4017882774634⟩⟩
private def midB : Iv := ⟨⟨false,30781226967522⟩,⟨false,30782278799972⟩⟩
private def halfB : Iv := ⟨⟨false,3989776428444⟩,⟨false,3990828260894⟩⟩
private def midDiff : Iv := ⟨⟨true,8008647549763⟩,⟨true,8007659203076⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142975941848⟩,⟨true,4142916377326⟩⟩,
    ⟨⟨false,132087925542⟩,⟨false,132088857775⟩⟩, ⟨⟨false,1183656558⟩,⟨false,1183747534⟩⟩,
    ⟨⟨true,13609356⟩,⟨true,13609217⟩⟩, ⟨⟨true,1051591⟩,⟨true,1051498⟩⟩,
    ⟨⟨false,10861⟩,⟨false,10866⟩⟩, ⟨⟨false,1372⟩,⟨false,1376⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142919724135⟩,⟨false,4142972630722⟩⟩,
    ⟨⟨false,126532105319⟩,⟨false,126568149790⟩⟩, ⟨⟨false,1358480187⟩,⟨false,1359155919⟩⟩,
    ⟨⟨true,10677286⟩,⟨true,10664174⟩⟩, ⟨⟨true,1131165⟩,⟨true,1129851⟩⟩,
    ⟨⟨false,3533⟩,⟨false,3560⟩⟩, ⟨⟨false,1599⟩,⟨false,1607⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1863796510721⟩,⟨false,1864412209582⟩⟩, [
        ⟨⟨false,1852079730306⟩,⟨false,1852702267834⟩⟩,
        ⟨⟨true,207931198408⟩,⟨true,207753764715⟩⟩,
        ⟨⟨false,23336438663⟩,⟨false,23368691503⟩⟩, ⟨⟨true,2629934537⟩,⟨true,2624893928⟩⟩,
        ⟨⟨false,295647735⟩,⟨false,296377665⟩⟩, ⟨⟨true,33444865⟩,⟨true,33343878⟩⟩,
        ⟨⟨false,3765543⟩,⟨false,3779120⟩⟩, ⟨⟨true,427595⟩,⟨true,425782⟩⟩,
        ⟨⟨false,48194⟩,⟨false,48456⟩⟩, ⟨⟨true,5519⟩,⟨true,5442⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩], [
        ⟨⟨false,1863796510721⟩,⟨false,1864412209582⟩⟩,
        ⟨⟨true,209249058525⟩,⟨true,209071684196⟩⟩,
        ⟨⟨false,23484880091⟩,⟨false,23517207689⟩⟩, ⟨⟨true,2646694049⟩,⟨true,2641635653⟩⟩,
        ⟨⟨false,297538409⟩,⟨false,298271424⟩⟩, ⟨⟨true,33659132⟩,⟨true,33557671⟩⟩,
        ⟨⟨false,3789743⟩,⟨false,3803400⟩⟩, ⟨⟨true,430349⟩,⟨true,428525⟩⟩,
        ⟨⟨false,48507⟩,⟨false,48771⟩⟩, ⟨⟨true,5552⟩,⟨true,5477⟩⟩,
        ⟨⟨false,602⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3217490952730⟩,⟨false,3218502252749⟩⟩, [
        ⟨⟨false,3199316551347⟩,⟨false,3200339541204⟩⟩,
        ⟨⟨true,339603974998⟩,⟨true,339309229592⟩⟩,
        ⟨⟨false,36206132096⟩,⟨false,36257681539⟩⟩, ⟨⟨true,3893894937⟩,⟨true,3886179951⟩⟩,
        ⟨⟨false,419480373⟩,⟨false,420551457⟩⟩, ⟨⟨true,45665605⟩,⟨true,45523137⟩⟩,
        ⟨⟨false,4965471⟩,⟨false,4983955⟩⟩, ⟨⟨true,546596⟩,⟨true,544189⟩⟩,
        ⟨⟨false,59880⟩,⟨false,60245⟩⟩, ⟨⟨true,6711⟩,⟨true,6577⟩⟩,
        ⟨⟨false,685⟩,⟨false,790⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩], [
        ⟨⟨false,3217490952730⟩,⟨false,3218502252749⟩⟩,
        ⟨⟨true,341554632996⟩,⟨true,341260028769⟩⟩,
        ⟨⟨false,36416709915⟩,⟨false,36468365538⟩⟩, ⟨⟨true,3916772833⟩,⟨true,3909033003⟩⟩,
        ⟨⟨false,421973159⟩,⟨false,423048424⟩⟩, ⟨⟨true,45939444⟩,⟨true,45796357⟩⟩,
        ⟨⟨false,4995542⟩,⟨false,5014130⟩⟩, ⟨⟨true,549934⟩,⟨true,547513⟩⟩,
        ⟨⟨false,60251⟩,⟨false,60619⟩⟩, ⟨⟨true,6747⟩,⟨true,6620⟩⟩,
        ⟨⟨false,692⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4192527173257⟩,⟨false,4193786304986⟩⟩, [
        ⟨⟨false,4170982693641⟩,⟨false,4172256764285⟩⟩,
        ⟨⟨true,420381225954⟩,⟨true,420009250483⟩⟩,
        ⟨⟨false,42925651211⟩,⟨false,42988445251⟩⟩, ⟨⟨true,4456158704⟩,⟨true,4447093097⟩⟩,
        ⟨⟨false,466418711⟩,⟨false,467638175⟩⟩, ⟨⟨true,49618544⟩,⟨true,49460560⟩⟩,
        ⟨⟨false,5296533⟩,⟨false,5316614⟩⟩, ⟨⟨true,574672⟩,⟨true,572075⟩⟩,
        ⟨⟨false,62214⟩,⟨false,62639⟩⟩, ⟨⟨true,6937⟩,⟨true,6752⟩⟩,
        ⟨⟨false,678⟩,⟨false,832⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩], [
        ⟨⟨false,4192527173257⟩,⟨false,4193786304986⟩⟩,
        ⟨⟨true,422613139760⟩,⟨true,422241369442⟩⟩,
        ⟨⟨false,43159770600⟩,⟨false,43222683221⟩⟩, ⟨⟨true,4481013974⟩,⟨true,4471920955⟩⟩,
        ⟨⟨false,469077549⟩,⟨false,470301543⟩⟩, ⟨⟨true,49906416⟩,⟨true,49747777⟩⟩,
        ⟨⟨false,5327786⟩,⟨false,5347974⟩⟩, ⟨⟨true,578110⟩,⟨true,575500⟩⟩,
        ⟨⟨false,62594⟩,⟨false,63021⟩⟩, ⟨⟨true,6973⟩,⟨true,6798⟩⟩,
        ⟨⟨false,685⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4888991382953⟩,⟨false,4890401064479⟩⟩, [
        ⟨⟨false,4865811333588⟩,⟨false,4867238001090⟩⟩,
        ⟨⟨true,467950038365⟩,⟨true,467527303408⟩⟩,
        ⟨⟨false,46187679983⟩,⟨false,46256809479⟩⟩, ⟨⟨true,4681565318⟩,⟨true,4671860941⟩⟩,
        ⟨⟨false,481962616⟩,⟨false,483240672⟩⟩, ⟨⟨true,50702409⟩,⟨true,50539303⟩⟩,
        ⟨⟨false,5371639⟩,⟨false,5392182⟩⟩, ⟨⟨true,579979⟩,⟨true,577302⟩⟩,
        ⟨⟨false,62559⟩,⟨false,63035⟩⟩, ⟨⟨true,6986⟩,⟨true,6753⟩⟩,
        ⟨⟨false,662⟩,⟨false,864⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩], [
        ⟨⟨false,4888991382953⟩,⟨false,4890401064479⟩⟩,
        ⟨⟨true,470294611431⟩,⟨true,469872120707⟩⟩,
        ⟨⟨false,46429593118⟩,⟨false,46498845734⟩⟩, ⟨⟨true,4706962311⟩,⟨true,4697229694⟩⟩,
        ⟨⟨false,484659121⟩,⟨false,485941802⟩⟩, ⟨⟨true,50992923⟩,⟨true,50829151⟩⟩,
        ⟨⟨false,5403078⟩,⟨false,5423728⟩⟩, ⟨⟨true,583429⟩,⟨true,580740⟩⟩,
        ⟨⟨false,62940⟩,⟨false,63418⟩⟩, ⟨⟨true,7022⟩,⟨true,6799⟩⟩,
        ⟨⟨false,669⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5382341014798⟩,⟨false,5383838609390⟩⟩, [
        ⟨⟨false,5358445493692⟩,⟨false,5359961270042⟩⟩,
        ⟨⟨true,494414959387⟩,⟨true,493958847735⟩⟩,
        ⟨⟨false,47614665789⟩,⟨false,47687196187⟩⟩, ⟨⟨true,4759346719⟩,⟨true,4749367725⟩⟩,
        ⟨⟨false,486196995⟩,⟨false,487495158⟩⟩, ⟨⟨true,50936451⟩,⟨true,50771921⟩⟩,
        ⟨⟨false,5384469⟩,⟨false,5405139⟩⟩, ⟨⟨true,580722⟩,⟨true,577991⟩⟩,
        ⟨⟨false,62574⟩,⟨false,63099⟩⟩, ⟨⟨true,7018⟩,⟨true,6737⟩⟩,
        ⟨⟨false,646⟩,⟨false,896⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩], [
        ⟨⟨false,5382341014798⟩,⟨false,5383838609390⟩⟩,
        ⟨⟨true,496798373943⟩,⟨true,496342525907⟩⟩,
        ⟨⟨false,47858701993⟩,⟨false,47931357024⟩⟩, ⟨⟨true,4784860578⟩,⟨true,4774853114⟩⟩,
        ⟨⟨false,488899942⟩,⟨false,490202754⟩⟩, ⟨⟨true,51227324⟩,⟨true,51062126⟩⟩,
        ⟨⟨false,5415930⟩,⟨false,5436706⟩⟩, ⟨⟨true,584175⟩,⟨true,581429⟩⟩,
        ⟨⟨false,62955⟩,⟨false,63482⟩⟩, ⟨⟨true,7054⟩,⟨true,6783⟩⟩,
        ⟨⟨false,653⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5728909256626⟩,⟨false,5730455466643⟩⟩, [
        ⟨⟨false,5704748421209⟩,⟨false,5706313440292⟩⟩,
        ⟨⟨true,507890720564⟩,⟨true,507412591360⟩⟩,
        ⟨⟨false,48143610088⟩,⟨false,48217830532⟩⟩, ⟨⟨true,4780481219⟩,⟨true,4770400856⟩⟩,
        ⟨⟨false,487042310⟩,⟨false,488346010⟩⟩, ⟨⟨true,50971062⟩,⟨true,50806217⟩⟩,
        ⟨⟨false,5385852⟩,⟨false,5406582⟩⟩, ⟨⟨true,580806⟩,⟨true,578026⟩⟩,
        ⟨⟨false,62558⟩,⟨false,63131⟩⟩, ⟨⟨true,7050⟩,⟨true,6721⟩⟩,
        ⟨⟨false,630⟩,⟨false,928⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩], [
        ⟨⟨false,5728909256626⟩,⟨false,5730455466643⟩⟩,
        ⟨⟨true,510284677613⟩,⟨true,509806819426⟩⟩,
        ⟨⟨false,48388070295⟩,⟨false,48462415796⟩⟩, ⟨⟨true,4806012338⟩,⟨true,4795903455⟩⟩,
        ⟨⟨false,489745961⟩,⟨false,491054311⟩⟩, ⟨⟨true,51261965⟩,⟨true,51096452⟩⟩,
        ⟨⟨false,5417314⟩,⟨false,5438149⟩⟩, ⟨⟨true,584259⟩,⟨true,581464⟩⟩,
        ⟨⟨false,62939⟩,⟨false,63514⟩⟩, ⟨⟨true,7086⟩,⟨true,6767⟩⟩,
        ⟨⟨false,637⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5970344500292⟩,⟨false,5971915434305⟩⟩, [
        ⟨⟨false,5946111751792⟩,⟨false,5947701765950⟩⟩,
        ⟨⟨true,513692510152⟩,⟨true,513199768477⟩⟩,
        ⟨⟨false,48286779388⟩,⟨false,48361723746⟩⟩, ⟨⟨true,4784151054⟩,⟨true,4774042620⟩⟩,
        ⟨⟨false,487137185⟩,⟨false,488441914⟩⟩, ⟨⟨true,50973640⟩,⟨true,50808718⟩⟩,
        ⟨⟨false,5385896⟩,⟨false,5406674⟩⟩, ⟨⟨true,580838⟩,⟨true,578010⟩⟩,
        ⟨⟨false,62542⟩,⟨false,63163⟩⟩, ⟨⟨true,7082⟩,⟨true,6705⟩⟩,
        ⟨⟨false,614⟩,⟨false,960⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩], [
        ⟨⟨false,5970344500292⟩,⟨false,5971915434305⟩⟩,
        ⟨⟨true,516088294540⟩,⟨true,515595825622⟩⟩,
        ⟨⟨false,48531287249⟩,⟨false,48606356759⟩⟩, ⟨⟨true,4809683447⟩,⟨true,4799546488⟩⟩,
        ⟨⟨false,489840871⟩,⟨false,491150247⟩⟩, ⟨⟨true,51264544⟩,⟨true,51098955⟩⟩,
        ⟨⟨false,5417358⟩,⟨false,5438241⟩⟩, ⟨⟨true,584291⟩,⟨true,581448⟩⟩,
        ⟨⟨false,62923⟩,⟨false,63546⟩⟩, ⟨⟨true,7118⟩,⟨true,6751⟩⟩,
        ⟨⟨false,621⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6137142377317⟩,⟨false,6138724082975⟩⟩, [
        ⟨⟨false,6112901199171⟩,⟨false,6114502049575⟩⟩,
        ⟨⟨true,515209429829⟩,⟨true,514706906837⟩⟩,
        ⟨⟨false,48303472444⟩,⟨false,48378618777⟩⟩, ⟨⟨true,4784359365⟩,⟨true,4774247235⟩⟩,
        ⟨⟨false,487139827⟩,⟨false,488444654⟩⟩, ⟨⟨true,50973704⟩,⟨true,50808733⟩⟩,
        ⟨⟨false,5385880⟩,⟨false,5406706⟩⟩, ⟨⟨true,580870⟩,⟨true,577994⟩⟩,
        ⟨⟨false,62526⟩,⟨false,63195⟩⟩, ⟨⟨true,7114⟩,⟨true,6689⟩⟩,
        ⟨⟨false,598⟩,⟨false,992⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩], [
        ⟨⟨false,6137142377317⟩,⟨false,6138724082975⟩⟩,
        ⟨⟨true,517605317429⟩,⟨true,517103067235⟩⟩,
        ⟨⟨false,48547981641⟩,⟨false,48623253140⟩⟩, ⟨⟨true,4809891776⟩,⟨true,4799751122⟩⟩,
        ⟨⟨false,489843513⟩,⟨false,491152987⟩⟩, ⟨⟨true,51264608⟩,⟨true,51098970⟩⟩,
        ⟨⟨false,5417342⟩,⟨false,5438273⟩⟩, ⟨⟨true,584323⟩,⟨true,581432⟩⟩,
        ⟨⟨false,62907⟩,⟨false,63578⟩⟩, ⟨⟨true,7150⟩,⟨true,6735⟩⟩,
        ⟨⟨false,605⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6251417105324⟩,⟨false,6253006147926⟩⟩, [
        ⟨⟨false,6227172826092⟩,⟨false,6228781045295⟩⟩,
        ⟨⟨true,514533561448⟩,⟨true,514024410368⟩⟩,
        ⟨⟨false,48309598628⟩,⟨false,48384832923⟩⟩, ⟨⟨true,4784296752⟩,⟨true,4774183301⟩⟩,
        ⟨⟨false,487140495⟩,⟨false,488445384⟩⟩, ⟨⟨true,50973717⟩,⟨true,50808698⟩⟩,
        ⟨⟨false,5385864⟩,⟨false,5406738⟩⟩, ⟨⟨true,580887⟩,⟨true,577963⟩⟩,
        ⟨⟨false,62510⟩,⟨false,63227⟩⟩, ⟨⟨true,7131⟩,⟨true,6658⟩⟩,
        ⟨⟨false,582⟩,⟨false,1024⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩], [
        ⟨⟨false,6251417105324⟩,⟨false,6253006147926⟩⟩,
        ⟨⟨true,516929417264⟩,⟨true,516420539274⟩⟩,
        ⟨⟨false,48554108171⟩,⟨false,48629467637⟩⟩, ⟨⟨true,4809829157⟩,⟨true,4799687184⟩⟩,
        ⟨⟨false,489844181⟩,⟨false,491153717⟩⟩, ⟨⟨true,51264621⟩,⟨true,51098935⟩⟩,
        ⟨⟨false,5417326⟩,⟨false,5438305⟩⟩, ⟨⟨true,584340⟩,⟨true,581401⟩⟩,
        ⟨⟨false,62891⟩,⟨false,63610⟩⟩, ⟨⟨true,7167⟩,⟨true,6704⟩⟩,
        ⟨⟨false,589⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6329055862489⟩,⟨false,6330653170279⟩⟩, [
        ⟨⟨false,6304793658674⟩,⟨false,6306410230760⟩⟩,
        ⟨⟨true,512904227968⟩,⟨true,512390524687⟩⟩,
        ⟨⟨false,48345264116⟩,⟨false,48420680809⟩⟩, ⟨⟨true,4783486022⟩,⟨true,4773366242⟩⟩,
        ⟨⟨false,487159531⟩,⟨false,488464648⟩⟩, ⟨⟨true,50973280⟩,⟨true,50808208⟩⟩,
        ⟨⟨false,5385854⟩,⟨false,5406776⟩⟩, ⟨⟨true,580903⟩,⟨true,577931⟩⟩,
        ⟨⟨false,62494⟩,⟨false,63259⟩⟩, ⟨⟨true,7147⟩,⟨true,6626⟩⟩,
        ⟨⟨false,566⟩,⟨false,1056⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩], [
        ⟨⟨false,6329055862489⟩,⟨false,6330653170279⟩⟩,
        ⟨⟨true,515299676208⟩,⟨true,514786247166⟩⟩,
        ⟨⟨false,48589783238⟩,⟨false,48665325096⟩⟩, ⟨⟨true,4809018197⟩,⟨true,4798869892⟩⟩,
        ⟨⟨false,489863221⟩,⟨false,491172986⟩⟩, ⟨⟨true,51264184⟩,⟨true,51098445⟩⟩,
        ⟨⟨false,5417316⟩,⟨false,5438343⟩⟩, ⟨⟨true,584356⟩,⟨true,581369⟩⟩,
        ⟨⟨false,62875⟩,⟨false,63642⟩⟩, ⟨⟨true,7183⟩,⟨true,6672⟩⟩,
        ⟨⟨false,573⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6381365877098⟩,⟨false,6382970980229⟩⟩, [
        ⟨⟨false,6357068932597⟩,⟨false,6358693401656⟩⟩,
        ⟨⟨true,511015319609⟩,⟨true,510498455342⟩⟩,
        ⟨⟨false,48414510742⟩,⟨false,48490145018⟩⟩, ⟨⟨true,4780911565⟩,⟨true,4770779914⟩⟩,
        ⟨⟨false,487256518⟩,⟨false,488562269⟩⟩, ⟨⟨true,50969602⟩,⟨true,50804454⟩⟩,
        ⟨⟨false,5385973⟩,⟨false,5406945⟩⟩, ⟨⟨true,580919⟩,⟨true,577899⟩⟩,
        ⟨⟨false,62478⟩,⟨false,63291⟩⟩, ⟨⟨true,7163⟩,⟨true,6594⟩⟩,
        ⟨⟨false,550⟩,⟨false,1088⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩], [
        ⟨⟨false,6381365877098⟩,⟨false,6382970980229⟩⟩,
        ⟨⟨true,513409476263⟩,⟨true,512892888094⟩⟩,
        ⟨⟨false,48659078538⟩,⟨false,48734837970⟩⟩, ⟨⟨true,4806441881⟩,⟨true,4796281703⟩⟩,
        ⟨⟨false,489960279⟩,⟨false,491270681⟩⟩, ⟨⟨true,51260502⟩,⟨true,51094689⟩⟩,
        ⟨⟨false,5417435⟩,⟨false,5438512⟩⟩, ⟨⟨true,584372⟩,⟨true,581337⟩⟩,
        ⟨⟨false,62859⟩,⟨false,63674⟩⟩, ⟨⟨true,7199⟩,⟨true,6640⟩⟩,
        ⟨⟨false,557⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6416317632752⟩,⟨false,6417929443099⟩⟩, [
        ⟨⟨false,6391974216492⟩,⟨false,6393605486537⟩⟩,
        ⟨⟨true,509223186197⟩,⟨true,508704105962⟩⟩,
        ⟨⟨false,48507189910⟩,⟨false,48583038417⟩⟩, ⟨⟨true,4776084125⟩,⟨true,4765936408⟩⟩,
        ⟨⟨false,487509721⟩,⟨false,488816615⟩⟩, ⟨⟨true,50956252⟩,⟨true,50790983⟩⟩,
        ⟨⟨false,5386660⟩,⟨false,5407686⟩⟩, ⟨⟨true,580904⟩,⟨true,577836⟩⟩,
        ⟨⟨false,62462⟩,⟨false,63323⟩⟩, ⟨⟨true,7179⟩,⟨true,6562⟩⟩,
        ⟨⟨false,534⟩,⟨false,1120⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩], [
        ⟨⟨false,6416317632752⟩,⟨false,6417929443099⟩⟩,
        ⟨⟨true,511614922354⟩,⟨true,511096120392⟩⟩,
        ⟨⟨false,48751884681⟩,⟨false,48827858355⟩⟩, ⟨⟨true,4801607734⟩,⟨true,4791431481⟩⟩,
        ⟨⟨false,490213838⟩,⟨false,491525384⟩⟩, ⟨⟨true,51247132⟩,⟨true,51081199⟩⟩,
        ⟨⟨false,5418123⟩,⟨false,5439254⟩⟩, ⟨⟨true,584357⟩,⟨true,581274⟩⟩,
        ⟨⟨false,62843⟩,⟨false,63706⟩⟩, ⟨⟨true,7215⟩,⟨true,6608⟩⟩,
        ⟨⟨false,541⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6439477231804⟩,⟨false,6441094486727⟩⟩, [
        ⟨⟨false,6415082175254⟩,⟨false,6416718966702⟩⟩,
        ⟨⟨true,507683806764⟩,⟨true,507163161755⟩⟩,
        ⟨⟨false,48610180737⟩,⟨false,48686221032⟩⟩, ⟨⟨true,4769163647⟩,⟨true,4758997428⟩⟩,
        ⟨⟨false,487976728⟩,⟨false,489285273⟩⟩, ⟨⟨true,50924625⟩,⟨true,50759175⟩⟩,
        ⟨⟨false,5388789⟩,⟨false,5409875⟩⟩, ⟨⟨true,580782⟩,⟨true,577665⟩⟩,
        ⟨⟨false,62448⟩,⟨false,63357⟩⟩, ⟨⟨true,7195⟩,⟨true,6530⟩⟩,
        ⟨⟨false,518⟩,⟨false,1152⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩], [
        ⟨⟨false,6439477231804⟩,⟨false,6441094486727⟩⟩,
        ⟨⟨true,510072073038⟩,⟨true,509551708406⟩⟩,
        ⟨⟨false,48855109673⟩,⟨false,48931275175⟩⟩, ⟨⟨true,4794671387⟩,⟨true,4784476618⟩⟩,
        ⟨⟨false,490681923⟩,⟨false,491995125⟩⟩, ⟨⟨true,51215431⟩,⟨true,51049318⟩⟩,
        ⟨⟨false,5420260⟩,⟨false,5441447⟩⟩, ⟨⟨true,584235⟩,⟨true,581103⟩⟩,
        ⟨⟨false,62829⟩,⟨false,63740⟩⟩, ⟨⟨true,7231⟩,⟨true,6576⟩⟩,
        ⟨⟨false,525⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6454695700771⟩,⟨false,6456317195442⟩⟩, [
        ⟨⟨false,6430249405325⟩,⟨false,6431890494557⟩⟩,
        ⟨⟨true,506440775718⟩,⟨true,505919009624⟩⟩,
        ⟨⟨false,48712344825⟩,⟨false,48788547510⟩⟩, ⟨⟨true,4760742480⟩,⟨true,4750557198⟩⟩,
        ⟨⟨false,488672861⟩,⟨false,489983461⟩⟩, ⟨⟨true,50866936⟩,⟨true,50701235⟩⟩,
        ⟨⟨false,5393563⟩,⟨false,5414718⟩⟩, ⟨⟨true,580406⟩,⟨true,577239⟩⟩,
        ⟨⟨false,62458⟩,⟨false,63415⟩⟩, ⟨⟨true,7211⟩,⟨true,6498⟩⟩,
        ⟨⟨false,502⟩,⟨false,1184⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩], [
        ⟨⟨false,6454695700771⟩,⟨false,6456317195442⟩⟩,
        ⟨⟨true,508824818423⟩,⟨true,508303334681⟩⟩,
        ⟨⟨false,48957622901⟩,⟨false,49033950877⟩⟩, ⟨⟨true,4786221274⟩,⟨true,4776007420⟩⟩,
        ⟨⟨false,491380462⟩,⟨false,492695723⟩⟩, ⟨⟨true,51157541⟩,⟨true,50991176⟩⟩,
        ⟨⟨false,5425052⟩,⟨false,5446306⟩⟩, ⟨⟨true,583858⟩,⟨true,580677⟩⟩,
        ⟨⟨false,62839⟩,⟨false,63798⟩⟩, ⟨⟨true,7247⟩,⟨true,6544⟩⟩,
        ⟨⟨false,509⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6464612893986⟩,⟨false,6466237586040⟩⟩, [
        ⟨⟨false,6440119560761⟩,⟨false,6441763888458⟩⟩,
        ⟨⟨true,505479854178⟩,⟨true,504957272265⟩⟩,
        ⟨⟨false,48806087981⟩,⟨false,48882423187⟩⟩, ⟨⟨true,4751578456⟩,⟨true,4741374921⟩⟩,
        ⟨⟨false,489570559⟩,⟨false,490883463⟩⟩, ⟨⟨true,50778839⟩,⟨true,50612820⟩⟩,
        ⟨⟨false,5402207⟩,⟨false,5423441⟩⟩, ⟨⟨true,579577⟩,⟨true,576358⟩⟩,
        ⟨⟨false,62519⟩,⟨false,63524⟩⟩, ⟨⟨true,7227⟩,⟨true,6466⟩⟩,
        ⟨⟨false,486⟩,⟨false,1216⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩], [
        ⟨⟨false,6464612893986⟩,⟨false,6466237586040⟩⟩,
        ⟨⟨true,507859298521⟩,⟨true,507337000438⟩⟩,
        ⟨⟨false,49051816504⟩,⟨false,49128277132⟩⟩, ⟨⟨true,4777013033⟩,⟨true,4766780893⟩⟩,
        ⟨⟨false,492282507⟩,⟨false,493600081⟩⟩, ⟨⟨true,51069013⟩,⟨true,50902330⟩⟩,
        ⟨⟨false,5433740⟩,⟨false,5455072⟩⟩, ⟨⟨true,583025⟩,⟨true,579793⟩⟩,
        ⟨⟨false,62900⟩,⟨false,63907⟩⟩, ⟨⟨true,7263⟩,⟨true,6512⟩⟩,
        ⟨⟨false,493⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6471021808372⟩,⟨false,6472648849530⟩⟩, [
        ⟨⟨false,6446487713919⟩,⟨false,6448134418087⟩⟩,
        ⟨⟨true,504761397598⟩,⟨true,504238224336⟩⟩,
        ⟨⟨false,48887269296⟩,⟨false,48963709698⟩⟩, ⟨⟨true,4742391346⟩,⟨true,4732171257⟩⟩,
        ⟨⟨false,490611850⟩,⟨false,491927178⟩⟩, ⟨⟨true,50660653⟩,⟨true,50494259⟩⟩,
        ⟨⟨false,5415622⟩,⟨false,5436947⟩⟩, ⟨⟨true,578071⟩,⟨true,574798⟩⟩,
        ⟨⟨false,62669⟩,⟨false,63722⟩⟩, ⟨⟨true,7231⟩,⟨true,6422⟩⟩,
        ⟨⟨false,470⟩,⟨false,1248⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩], [
        ⟨⟨false,6471021808372⟩,⟨false,6472648849530⟩⟩,
        ⟨⟨true,507136228966⟩,⟨true,506613340442⟩⟩,
        ⟨⟨false,49133520668⟩,⟨false,49210086667⟩⟩, ⟨⟨true,4767766568⟩,⟨true,4757517828⟩⟩,
        ⟨⟨false,493330547⟩,⟨false,494650551⟩⟩, ⟨⟨true,50950056⟩,⟨true,50782999⟩⟩,
        ⟨⟨false,5447243⟩,⟨false,5468668⟩⟩, ⟨⟨true,581507⟩,⟨true,578223⟩⟩,
        ⟨⟨false,63051⟩,⟨false,64109⟩⟩, ⟨⟨true,7267⟩,⟨true,6468⟩⟩,
        ⟨⟨false,477⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4959297175513⟩,⟨false,4965268237558⟩⟩, [
        ⟨⟨false,4930696021727⟩,⟨false,4936672404751⟩⟩,
        ⟨⟨true,530614518101⟩,⟨true,529559312916⟩⟩,
        ⟨⟨false,56951743340⟩,⟨false,57110283138⟩⟩, ⟨⟨true,6155085846⟩,⟨true,6133094740⟩⟩,
        ⟨⟨false,661341704⟩,⟨false,664250565⟩⟩, ⟨⟨true,71779498⟩,⟨true,71406579⟩⟩,
        ⟨⟨false,7719825⟩,⟨false,7766625⟩⟩, ⟨⟨true,841443⟩,⟨true,835640⟩⟩,
        ⟨⟨false,90550⟩,⟨false,91293⟩⟩, ⟨⟨true,9936⟩,⟨true,9805⟩⟩,
        ⟨⟨false,1041⟩,⟨false,1105⟩⟩, ⟨⟨true,144⟩,⟨true,90⟩⟩], [
        ⟨⟨false,4959297175513⟩,⟨false,4965268237558⟩⟩,
        ⟨⟨true,533696471323⟩,⟨true,532639374598⟩⟩,
        ⟨⟨false,57283873942⟩,⟨false,57442886977⟩⟩, ⟨⟨true,6191027577⟩,⟨true,6168955912⟩⟩,
        ⟨⟨false,665218727⟩,⟨false,668139518⟩⟩, ⟨⟨true,72200831⟩,⟨true,71826257⟩⟩,
        ⟨⟨false,7765315⟩,⟨false,7812326⟩⟩, ⟨⟨true,846406⟩,⟨true,840577⟩⟩,
        ⟨⟨false,91088⟩,⟨false,91832⟩⟩, ⟨⟨true,9994⟩,⟨true,9865⟩⟩,
        ⟨⟨false,1047⟩,⟨false,1113⟩⟩, ⟨⟨true,144⟩,⟨true,90⟩⟩, ⟨⟨true,13⟩,⟨false,39⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8121473395412⟩,⟨false,8130780954860⟩⟩, [
        ⟨⟨false,8079010749619⟩,⟨false,8088329778570⟩⟩,
        ⟨⟨true,825782318280⟩,⟨true,824163886180⟩⟩,
        ⟨⟨false,84569046619⟩,⟨false,84804242806⟩⟩, ⟨⟨true,8758107243⟩,⟨true,8726640680⟩⟩,
        ⟨⟨false,905328580⟩,⟨false,909346477⟩⟩, ⟨⟨true,94897377⟩,⟨true,94399079⟩⟩,
        ⟨⟨false,9890209⟩,⟨false,9950876⟩⟩, ⟨⟨true,1048176⟩,⟨true,1040840⟩⟩,
        ⟨⟨false,109968⟩,⟨false,110907⟩⟩, ⟨⟨true,11822⟩,⟨true,11625⟩⟩,
        ⟨⟨false,1192⟩,⟨false,1308⟩⟩, ⟨⟨true,186⟩,⟨true,81⟩⟩], [
        ⟨⟨false,8121473395412⟩,⟨false,8130780954860⟩⟩,
        ⟨⟨true,830166579294⟩,⟨true,828545692369⟩⟩,
        ⟨⟨false,85023639246⟩,⟨false,85259470649⟩⟩, ⟨⟨true,8805615168⟩,⟨true,8774042348⟩⟩,
        ⟨⟨false,910294990⟩,⟨false,914328243⟩⟩, ⟨⟨true,95422130⟩,⟨true,94921762⟩⟩,
        ⟨⟨false,9945453⟩,⟨false,10006381⟩⟩, ⟨⟨true,1054071⟩,⟨true,1046701⟩⟩,
        ⟨⟨false,110594⟩,⟨false,111535⟩⟩, ⟨⟨true,11888⟩,⟨true,11693⟩⟩,
        ⟨⟨false,1198⟩,⟨false,1317⟩⟩, ⟨⟨true,186⟩,⟨true,81⟩⟩, ⟨⟨true,29⟩,⟨false,71⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10121240449308⟩,⟨false,10132360410965⟩⟩, [
        ⟨⟨false,10072413908072⟩,⟨false,10083550061374⟩⟩,
        ⟨⟨true,984893288277⟩,⟨true,982979798818⟩⟩,
        ⟨⟨false,97253772310⟩,⟨false,97524772901⟩⟩, ⟨⟨true,9777611608⟩,⟨true,9742279358⟩⟩,
        ⟨⟨false,986845638⟩,⟨false,991255555⟩⟩, ⟨⟨true,101493862⟩,⟨true,100957295⟩⟩,
        ⟨⟨false,10419038⟩,⟨false,10483371⟩⟩, ⟨⟨true,1091274⟩,⟨true,1083567⟩⟩,
        ⟨⟨false,113407⟩,⟨false,114424⟩⟩, ⟨⟨true,12131⟩,⟨true,11882⟩⟩,
        ⟨⟨false,1189⟩,⟨false,1355⟩⟩, ⟨⟨true,218⟩,⟨true,65⟩⟩], [
        ⟨⟨false,10121240449308⟩,⟨false,10132360410965⟩⟩,
        ⟨⟨true,989787218681⟩,⟨true,987871151700⟩⟩,
        ⟨⟨false,97749262388⟩,⟨false,98020948984⟩⟩, ⟨⟨true,9828417286⟩,⟨true,9792971342⟩⟩,
        ⟨⟨false,992077381⟩,⟨false,996503521⟩⟩, ⟨⟨true,102040152⟩,⟨true,101501423⟩⟩,
        ⟨⟨false,10476020⟩,⟨false,10540623⟩⟩, ⟨⟨true,1097310⟩,⟨true,1089568⟩⟩,
        ⟨⟨false,114043⟩,⟨false,115063⟩⟩, ⟨⟨true,12197⟩,⟨true,11951⟩⟩,
        ⟨⟨false,1195⟩,⟨false,1364⟩⟩, ⟨⟨true,218⟩,⟨true,65⟩⟩, ⟨⟨true,45⟩,⟨false,103⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11375536787889⟩,⟨false,11387606945334⟩⟩, [
        ⟨⟨false,11323991524100⟩,⟨false,11336080898794⟩⟩,
        ⟨⟨true,1067257640917⟩,⟨true,1065191985525⟩⟩,
        ⟨⟨false,102674181142⟩,⟨false,102961260764⟩⟩,
        ⟨⟨true,10137768324⟩,⟨true,10100962432⟩⟩, ⟨⟨false,1010665112⟩,⟨false,1015200767⟩⟩,
        ⟨⟨true,103091429⟩,⟨true,102544553⟩⟩, ⟨⟨false,10525147⟩,⟨false,10590330⟩⟩,
        ⟨⟨true,1098479⟩,⟨true,1090664⟩⟩, ⟨⟨false,113861⟩,⟨false,114932⟩⟩,
        ⟨⟨true,12188⟩,⟨true,11889⟩⟩, ⟨⟨false,1173⟩,⟨false,1387⟩⟩, ⟨⟨true,250⟩,⟨true,49⟩⟩], [
        ⟨⟨false,11375536787889⟩,⟨false,11387606945334⟩⟩,
        ⟨⟨true,1072331482900⟩,⟨true,1070263244497⟩⟩,
        ⟨⟨false,103181618522⟩,⟨false,103469398479⟩⟩,
        ⟨⟨true,10189372051⟩,⟨true,10152450559⟩⟩, ⟨⟨false,1015950090⟩,⟨false,1020502155⟩⟩,
        ⟨⟨true,103641302⟩,⟨true,103092250⟩⟩, ⟨⟨false,10582368⟩,⟨false,10647825⟩⟩,
        ⟨⟨true,1104528⟩,⟨true,1096680⟩⟩, ⟨⟨false,114497⟩,⟨false,115572⟩⟩,
        ⟨⟨true,12254⟩,⟨true,11958⟩⟩, ⟨⟨false,1179⟩,⟨false,1396⟩⟩, ⟨⟨true,250⟩,⟨true,49⟩⟩,
        ⟨⟨true,61⟩,⟨false,135⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12155812886256⟩,⟨false,12168358126969⟩⟩, [
        ⟨⟨false,12103219677397⟩,⟨false,12115785813024⟩⟩,
        ⟨⟨true,1107561886433⟩,⟨true,1105418863182⟩⟩,
        ⟨⟨false,104763535041⟩,⟨false,105057456612⟩⟩,
        ⟨⟨true,10247439119⟩,⟨true,10210123811⟩⟩, ⟨⟨false,1016400856⟩,⟨false,1020971523⟩⟩,
        ⟨⟨true,103396761⟩,⟨true,102847554⟩⟩, ⟨⟨false,10541222⟩,⟨false,10606586⟩⟩,
        ⟨⟨true,1099370⟩,⟨true,1091500⟩⟩, ⟨⟨false,113882⟩,⟨false,115003⟩⟩,
        ⟨⟨true,12220⟩,⟨true,11873⟩⟩, ⟨⟨false,1157⟩,⟨false,1419⟩⟩, ⟨⟨true,282⟩,⟨true,33⟩⟩], [
        ⟨⟨false,12155812886256⟩,⟨false,12168358126969⟩⟩,
        ⟨⟨true,1112690468850⟩,⟨true,1110544873654⟩⟩,
        ⟨⟨false,105273849281⟩,⟨false,105568474737⟩⟩,
        ⟨⟨true,10299195246⟩,⟨true,10261763923⟩⟩, ⟨⟨false,1021693902⟩,⟨false,1026281019⟩⟩,
        ⟨⟨true,103947065⟩,⟨true,103395682⟩⟩, ⟨⟨false,10598465⟩,⟨false,10664101⟩⟩,
        ⟨⟨true,1105420⟩,⟨true,1097516⟩⟩, ⟨⟨false,114518⟩,⟨false,115643⟩⟩,
        ⟨⟨true,12286⟩,⟨true,11942⟩⟩, ⟨⟨false,1163⟩,⟨false,1428⟩⟩, ⟨⟨true,282⟩,⟨true,33⟩⟩,
        ⟨⟨true,77⟩,⟨false,167⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12637232583810⟩,⟨false,12649999395418⟩⟩, [
        ⟨⟨false,12584296277823⟩,⟨false,12597084783185⟩⟩,
        ⟨⟨true,1125632871101⟩,⟨true,1123450812651⟩⟩,
        ⟨⟨false,105447330835⟩,⟨false,105743942526⟩⟩,
        ⟨⟨true,10273808440⟩,⟨true,10236341812⟩⟩, ⟨⟨false,1017416519⟩,⟨false,1021995014⟩⟩,
        ⟨⟨true,103436886⟩,⟨true,102887264⟩⟩, ⟨⟨false,10542769⟩,⟨false,10608195⟩⟩,
        ⟨⟨true,1099457⟩,⟨true,1091539⟩⟩, ⟨⟨false,113866⟩,⟨false,115035⟩⟩,
        ⟨⟨true,12252⟩,⟨true,11857⟩⟩, ⟨⟨false,1141⟩,⟨false,1451⟩⟩, ⟨⟨true,314⟩,⟨true,17⟩⟩], [
        ⟨⟨false,12637232583810⟩,⟨false,12649999395418⟩⟩,
        ⟨⟨true,1130774602253⟩,⟨true,1128589977953⟩⟩,
        ⟨⟨false,105958154685⟩,⟨false,106255471008⟩⟩,
        ⟨⟨true,10325584575⟩,⟨true,10288001853⟩⟩, ⟨⟨false,1022710352⟩,⟨false,1027305301⟩⟩,
        ⟨⟨true,103987220⟩,⟨true,103435421⟩⟩, ⟨⟨false,10600014⟩,⟨false,10665710⟩⟩,
        ⟨⟨true,1105507⟩,⟨true,1097555⟩⟩, ⟨⟨false,114502⟩,⟨false,115675⟩⟩,
        ⟨⟨true,12318⟩,⟨true,11926⟩⟩, ⟨⟨false,1147⟩,⟨false,1460⟩⟩, ⟨⟨true,314⟩,⟨true,17⟩⟩,
        ⟨⟨true,93⟩,⟨false,199⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12931828559304⟩,⟨false,12944687193628⟩⟩, [
        ⟨⟨false,12878809723859⟩,⟨false,12891690355064⟩⟩,
        ⟨⟨true,1132503805605⟩,⟨true,1130301965151⟩⟩,
        ⟨⟨false,105611602659⟩,⟨false,105909131196⟩⟩,
        ⟨⟨true,10277888079⟩,⟨true,10240387452⟩⟩, ⟨⟨false,1017518464⟩,⟨false,1022098151⟩⟩,
        ⟨⟨true,103439565⟩,⟨true,102889865⟩⟩, ⟨⟨false,10542812⟩,⟨false,10608288⟩⟩,
        ⟨⟨true,1099489⟩,⟨true,1091523⟩⟩, ⟨⟨false,113850⟩,⟨false,115067⟩⟩,
        ⟨⟨true,12284⟩,⟨true,11841⟩⟩, ⟨⟨false,1125⟩,⟨false,1483⟩⟩, ⟨⟨true,346⟩,⟨true,1⟩⟩], [
        ⟨⟨false,12931828559304⟩,⟨false,12944687193628⟩⟩,
        ⟨⟨true,1137647567662⟩,⟨true,1135443162822⟩⟩,
        ⟨⟨false,106122477725⟩,⟨false,106420711017⟩⟩,
        ⟨⟨true,10329665536⟩,⟨true,10292048810⟩⟩, ⟨⟨false,1022812333⟩,⟨false,1027408470⟩⟩,
        ⟨⟨true,103989900⟩,⟨true,103438024⟩⟩, ⟨⟨false,10600057⟩,⟨false,10665803⟩⟩,
        ⟨⟨true,1105539⟩,⟨true,1097539⟩⟩, ⟨⟨false,114486⟩,⟨false,115707⟩⟩,
        ⟨⟨true,12350⟩,⟨true,11910⟩⟩, ⟨⟨false,1131⟩,⟨false,1492⟩⟩, ⟨⟨true,346⟩,⟨true,1⟩⟩,
        ⟨⟨true,109⟩,⟨false,231⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13110624298207⟩,⟨false,13123512112412⟩⟩, [
        ⟨⟨false,13057596692806⟩,⟨false,13070506566459⟩⟩,
        ⟨⟨true,1134116843745⟩,⟨true,1131904741538⟩⟩,
        ⟨⟨false,105628974598⟩,⟨false,105926712693⟩⟩,
        ⟨⟨true,10278099191⟩,⟨true,10240594809⟩⟩, ⟨⟨false,1017521061⟩,⟨false,1022100849⟩⟩,
        ⟨⟨true,103439627⟩,⟨true,102889878⟩⟩, ⟨⟨false,10542796⟩,⟨false,10608320⟩⟩,
        ⟨⟨true,1099521⟩,⟨true,1091507⟩⟩, ⟨⟨false,113834⟩,⟨false,115099⟩⟩,
        ⟨⟨true,12316⟩,⟨true,11825⟩⟩, ⟨⟨false,1109⟩,⟨false,1515⟩⟩, ⟨⟨true,378⟩,⟨false,15⟩⟩], [
        ⟨⟨false,13110624298207⟩,⟨false,13123512112412⟩⟩,
        ⟨⟨true,1139260710421⟩,⟨true,1137046043828⟩⟩,
        ⟨⟨false,106139850985⟩,⟨false,106438293845⟩⟩,
        ⟨⟨true,10329876666⟩,⟨true,10292256183⟩⟩, ⟨⟨false,1022814930⟩,⟨false,1027411168⟩⟩,
        ⟨⟨true,103989962⟩,⟨true,103438037⟩⟩, ⟨⟨false,10600041⟩,⟨false,10665835⟩⟩,
        ⟨⟨true,1105571⟩,⟨true,1097523⟩⟩, ⟨⟨false,114470⟩,⟨false,115739⟩⟩,
        ⟨⟨true,12382⟩,⟨true,11894⟩⟩, ⟨⟨false,1115⟩,⟨false,1524⟩⟩, ⟨⟨true,378⟩,⟨false,15⟩⟩,
        ⟨⟨true,125⟩,⟨false,263⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13218242246857⟩,⟨false,13231146624193⟩⟩, [
        ⟨⟨false,13165212150534⟩,⟨false,13178138613346⟩⟩,
        ⟨⟨true,1133540305079⟩,⟨true,1131322215692⟩⟩,
        ⟨⟨false,105633894375⟩,⟨false,105931704341⟩⟩,
        ⟨⟨true,10278051887⟩,⟨true,10240546486⟩⟩, ⟨⟨false,1017521532⟩,⟨false,1022101377⟩⟩,
        ⟨⟨true,103439642⟩,⟨true,102889845⟩⟩, ⟨⟨false,10542780⟩,⟨false,10608352⟩⟩,
        ⟨⟨true,1099538⟩,⟨true,1091476⟩⟩, ⟨⟨false,113818⟩,⟨false,115131⟩⟩,
        ⟨⟨true,12333⟩,⟨true,11794⟩⟩, ⟨⟨false,1093⟩,⟨false,1547⟩⟩, ⟨⟨true,395⟩,⟨false,46⟩⟩], [
        ⟨⟨false,13218242246857⟩,⟨false,13231146624193⟩⟩,
        ⟨⟨true,1138684147736⟩,⟨true,1136463494185⟩⟩,
        ⟨⟨false,106144771007⟩,⟨false,106443285744⟩⟩,
        ⟨⟨true,10329829359⟩,⟨true,10292207858⟩⟩, ⟨⟨false,1022815401⟩,⟨false,1027411696⟩⟩,
        ⟨⟨true,103989977⟩,⟨true,103438004⟩⟩, ⟨⟨false,10600025⟩,⟨false,10665867⟩⟩,
        ⟨⟨true,1105588⟩,⟨true,1097492⟩⟩, ⟨⟨false,114454⟩,⟨false,115771⟩⟩,
        ⟨⟨true,12399⟩,⟨true,11863⟩⟩, ⟨⟨false,1099⟩,⟨false,1556⟩⟩, ⟨⟨true,395⟩,⟨false,46⟩⟩,
        ⟨⟨true,141⟩,⟨false,295⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13282481916640⟩,⟨false,13295406343230⟩⟩, [
        ⟨⟨false,13229438589654⟩,⟨false,13242385169626⟩⟩,
        ⟨⟨true,1132267901274⟩,⟨true,1130045784705⟩⟩,
        ⟨⟨false,105660210108⟩,⟨false,105958169148⟩⟩,
        ⟨⟨true,10277485960⟩,⟨true,10239975785⟩⟩, ⟨⟨false,1017534110⟩,⟨false,1022114134⟩⟩,
        ⟨⟨true,103439377⟩,⟨true,102889528⟩⟩, ⟨⟨false,10542766⟩,⟨false,10608386⟩⟩,
        ⟨⟨true,1099554⟩,⟨true,1091444⟩⟩, ⟨⟨false,113802⟩,⟨false,115163⟩⟩,
        ⟨⟨true,12349⟩,⟨true,11762⟩⟩, ⟨⟨false,1077⟩,⟨false,1579⟩⟩, ⟨⟨true,411⟩,⟨false,78⟩⟩], [
        ⟨⟨false,13282481916640⟩,⟨false,13295406343230⟩⟩,
        ⟨⟨true,1137411459358⟩,⟨true,1135186779388⟩⟩,
        ⟨⟨false,106171093078⟩,⟨false,106469756882⟩⟩,
        ⟨⟨true,10329263289⟩,⟨true,10291637009⟩⟩, ⟨⟨false,1022827982⟩,⟨false,1027424455⟩⟩,
        ⟨⟨true,103989712⟩,⟨true,103437687⟩⟩, ⟨⟨false,10600011⟩,⟨false,10665901⟩⟩,
        ⟨⟨true,1105604⟩,⟨true,1097460⟩⟩, ⟨⟨false,114438⟩,⟨false,115803⟩⟩,
        ⟨⟨true,12415⟩,⟨true,11831⟩⟩, ⟨⟨false,1083⟩,⟨false,1588⟩⟩, ⟨⟨true,411⟩,⟨false,78⟩⟩,
        ⟨⟨true,157⟩,⟨false,327⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13320513844965⟩,⟨false,13333456325436⟩⟩, [
        ⟨⟨false,13267447688579⟩,⟨false,13280412392470⟩⟩,
        ⟨⟨true,1130962599873⟩,⟨true,1128737657564⟩⟩,
        ⟨⟨false,105705696242⟩,⟨false,106003831670⟩⟩,
        ⟨⟨true,10275877969⟩,⟨true,10238358950⟩⟩, ⟨⟨false,1017591723⟩,⟨false,1022172197⟩⟩,
        ⟨⟨true,103437306⟩,⟨true,102887394⟩⟩, ⟨⟨false,10542820⟩,⟨false,10608488⟩⟩,
        ⟨⟨true,1099570⟩,⟨true,1091412⟩⟩, ⟨⟨false,113786⟩,⟨false,115195⟩⟩,
        ⟨⟨true,12365⟩,⟨true,11730⟩⟩, ⟨⟨false,1061⟩,⟨false,1611⟩⟩, ⟨⟨true,427⟩,⟨false,110⟩⟩], [
        ⟨⟨false,13320513844965⟩,⟨false,13333456325436⟩⟩,
        ⟨⟨true,1136105350972⟩,⟨true,1133877846296⟩⟩,
        ⟨⟨false,106216608141⟩,⟨false,106515448331⟩⟩,
        ⟨⟨true,10327654246⟩,⟨true,10290019122⟩⟩, ⟨⟨false,1022885635⟩,⟨false,1027482559⟩⟩,
        ⟨⟨true,103987640⟩,⟨true,103435550⟩⟩, ⟨⟨false,10600065⟩,⟨false,10666003⟩⟩,
        ⟨⟨true,1105620⟩,⟨true,1097428⟩⟩, ⟨⟨false,114422⟩,⟨false,115835⟩⟩,
        ⟨⟨true,12431⟩,⟨true,11799⟩⟩, ⟨⟨false,1067⟩,⟨false,1620⟩⟩, ⟨⟨true,427⟩,⟨false,110⟩⟩,
        ⟨⟨true,173⟩,⟨false,359⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13342845445311⟩,⟨false,13355802256313⟩⟩, [
        ⟨⟨false,13289752286920⟩,⟨false,13302731376685⟩⟩,
        ⟨⟨true,1129870820056⟩,⟨true,1127643852617⟩⟩,
        ⟨⟨false,105759525859⟩,⟨false,106057832379⟩⟩,
        ⟨⟨true,10273204527⟩,⟨true,10235673614⟩⟩, ⟨⟨false,1017725435⟩,⟨false,1022306712⟩⟩,
        ⟨⟨true,103430594⟩,⟨true,102880586⟩⟩, ⟨⟨false,10543136⟩,⟨false,10608854⟩⟩,
        ⟨⟨true,1099578⟩,⟨true,1091372⟩⟩, ⟨⟨false,113770⟩,⟨false,115227⟩⟩,
        ⟨⟨true,12381⟩,⟨true,11698⟩⟩, ⟨⟨false,1045⟩,⟨false,1643⟩⟩, ⟨⟨true,443⟩,⟨false,142⟩⟩], [
        ⟨⟨false,13342845445311⟩,⟨false,13355802256313⟩⟩,
        ⟨⟨true,1135012230168⟩,⟨true,1132782701263⟩⟩,
        ⟨⟨false,106270504837⟩,⟨false,106569516155⟩⟩,
        ⟨⟨true,10324977423⟩,⟨true,10287330401⟩⟩, ⟨⟨false,1023019517⟩,⟨false,1027617242⟩⟩,
        ⟨⟨true,103980918⟩,⟨true,103428735⟩⟩, ⟨⟨false,10600381⟩,⟨false,10666370⟩⟩,
        ⟨⟨true,1105628⟩,⟨true,1097388⟩⟩, ⟨⟨false,114406⟩,⟨false,115867⟩⟩,
        ⟨⟨true,12447⟩,⟨true,11767⟩⟩, ⟨⟨false,1051⟩,⟨false,1652⟩⟩, ⟨⟨true,443⟩,⟨false,142⟩⟩,
        ⟨⟨true,189⟩,⟨false,391⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13355850668251⟩,⟨false,13368818054334⟩⟩, [
        ⟨⟨false,13302731038191⟩,⟨false,13315720740059⟩⟩,
        ⟨⟨true,1129044977843⟩,⟨true,1126816532848⟩⟩,
        ⟨⟨false,105812301954⟩,⟨false,106110759459⟩⟩,
        ⟨⟨true,10269817059⟩,⟨true,10232272838⟩⟩, ⟨⟨false,1017943797⟩,⟨false,1022526188⟩⟩,
        ⟨⟨true,103416479⟩,⟨true,102866339⟩⟩, ⟨⟨false,10544032⟩,⟨false,10609804⟩⟩,
        ⟨⟨true,1099541⟩,⟨true,1091287⟩⟩, ⟨⟨false,113754⟩,⟨false,115259⟩⟩,
        ⟨⟨true,12397⟩,⟨true,11666⟩⟩, ⟨⟨false,1029⟩,⟨false,1675⟩⟩, ⟨⟨true,459⟩,⟨false,174⟩⟩], [
        ⟨⟨false,13355850668251⟩,⟨false,13368818054334⟩⟩,
        ⟨⟨true,1134184688814⟩,⟨true,1131953682974⟩⟩,
        ⟨⟨false,106323390468⟩,⟨false,106622552849⟩⟩,
        ⟨⟨true,10321582864⟩,⟨true,10283922521⟩⟩, ⟨⟨false,1023238340⟩,⟨false,1027837181⟩⟩,
        ⟨⟨true,103966774⟩,⟨true,103414458⟩⟩, ⟨⟨false,10601279⟩,⟨false,10667321⟩⟩,
        ⟨⟨true,1105591⟩,⟨true,1097303⟩⟩, ⟨⟨false,114390⟩,⟨false,115899⟩⟩,
        ⟨⟨true,12463⟩,⟨true,11735⟩⟩, ⟨⟨false,1035⟩,⟨false,1684⟩⟩, ⟨⟨true,459⟩,⟨false,174⟩⟩,
        ⟨⟨true,205⟩,⟨false,423⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13363362436982⟩,⟨false,13376337252067⟩⟩, [
        ⟨⟨false,13310219655857⟩,⟨false,13323216807922⟩⟩,
        ⟨⟨true,1128457973018⟩,⟨true,1126228452326⟩⟩,
        ⟨⟨false,105858447957⟩,⟨false,106157031085⟩⟩,
        ⟨⟨true,10266178887⟩,⟨true,10228621370⟩⟩, ⟨⟨false,1018231457⟩,⟨false,1022815191⟩⟩,
        ⟨⟨true,103393689⟩,⟨true,102843379⟩⟩, ⟨⟨false,10545822⟩,⟨false,10611652⟩⟩,
        ⟨⟨true,1099420⟩,⟨true,1091117⟩⟩, ⟨⟨false,113740⟩,⟨false,115293⟩⟩,
        ⟨⟨true,12413⟩,⟨true,11634⟩⟩, ⟨⟨false,1013⟩,⟨false,1707⟩⟩, ⟨⟨true,475⟩,⟨false,206⟩⟩], [
        ⟨⟨false,13363362436982⟩,⟨false,13376337252067⟩⟩,
        ⟨⟨true,1133595858687⟩,⟨true,1131363777218⟩⟩,
        ⟨⟨false,106369680797⟩,⟨false,106668968938⟩⟩,
        ⟨⟨true,10317933246⟩,⟨true,10280259588⟩⟩, ⟨⟨false,1023526910⟩,⟨false,1028127093⟩⟩,
        ⟨⟨true,103943910⟩,⟨true,103391425⟩⟩, ⟨⟨false,10603076⟩,⟨false,10669176⟩⟩,
        ⟨⟨true,1105470⟩,⟨true,1097132⟩⟩, ⟨⟨false,114376⟩,⟨false,115933⟩⟩,
        ⟨⟨true,12479⟩,⟨true,11703⟩⟩, ⟨⟨false,1019⟩,⟨false,1716⟩⟩, ⟨⟨true,475⟩,⟨false,206⟩⟩,
        ⟨⟨true,221⟩,⟨false,455⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13367665652198⟩,⟨false,13380645498776⟩⟩, [
        ⟨⟨false,13314504146832⟩,⟨false,13327506340283⟩⟩,
        ⟨⟨true,1128058588787⟩,⟨true,1125828299110⟩⟩,
        ⟨⟨false,105895754151⟩,⟨false,106194437774⟩⟩,
        ⟨⟨true,10262686989⟩,⟨true,10225117145⟩⟩, ⟨⟨false,1018558972⟩,⟨false,1023144159⟩⟩,
        ⟨⟨true,103362924⟩,⟨true,102812413⟩⟩, ⟨⟨false,10548697⟩,⟨false,10614593⟩⟩,
        ⟨⟨true,1099171⟩,⟨true,1090817⟩⟩, ⟨⟨false,113743⟩,⟨false,115344⟩⟩,
        ⟨⟨true,12429⟩,⟨true,11602⟩⟩, ⟨⟨false,997⟩,⟨false,1739⟩⟩, ⟨⟨true,491⟩,⟨false,238⟩⟩], [
        ⟨⟨false,13367665652198⟩,⟨false,13380645498776⟩⟩,
        ⟨⟨true,1133194721782⟩,⟨true,1130961870891⟩⟩,
        ⟨⟨false,106407151386⟩,⟨false,106706540201⟩⟩,
        ⟨⟨true,10314425897⟩,⟨true,10276739885⟩⟩, ⟨⟨false,1023855880⟩,⟨false,1028457519⟩⟩,
        ⟨⟨true,103913010⟩,⟨true,103360320⟩⟩, ⟨⟨false,10605964⟩,⟨false,10672130⟩⟩,
        ⟨⟨true,1105219⟩,⟨true,1096831⟩⟩, ⟨⟨false,114379⟩,⟨false,115984⟩⟩,
        ⟨⟨true,12495⟩,⟨true,11671⟩⟩, ⟨⟨false,1003⟩,⟨false,1748⟩⟩, ⟨⟨true,491⟩,⟨false,238⟩⟩,
        ⟨⟨true,237⟩,⟨false,487⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13370110604411⟩,⟨false,13383093761264⟩⟩, [
        ⟨⟨false,13316934806938⟩,⟨false,13329940313431⟩⟩,
        ⟨⟨true,1127795786710⟩,⟨true,1125564958748⟩⟩,
        ⟨⟨false,105924212381⟩,⟨false,106222974175⟩⟩,
        ⟨⟨true,10259600556⟩,⟨true,10222019939⟩⟩, ⟨⟨false,1018894218⟩,⟨false,1023480860⟩⟩,
        ⟨⟨true,103326471⟩,⟨true,102775733⟩⟩, ⟨⟨false,10552646⟩,⟨false,10618615⟩⟩,
        ⟨⟨true,1098760⟩,⟨true,1090357⟩⟩, ⟨⟨false,113766⟩,⟨false,115416⟩⟩,
        ⟨⟨true,12445⟩,⟨true,11570⟩⟩, ⟨⟨false,981⟩,⟨false,1771⟩⟩, ⟨⟨true,507⟩,⟨false,270⟩⟩], [
        ⟨⟨false,13370110604411⟩,⟨false,13383093761264⟩⟩,
        ⟨⟨true,1132930369618⟩,⟨true,1130696979642⟩⟩,
        ⟨⟨false,106435778000⟩,⟨false,106735245190⟩⟩,
        ⟨⟨true,10311321144⟩,⟨true,10273624322⟩⟩, ⟨⟨false,1024193122⟩,⟨false,1028796221⟩⟩,
        ⟨⟨true,103876343⟩,⟨true,103323421⟩⟩, ⟨⟨false,10609940⟩,⟨false,10676174⟩⟩,
        ⟨⟨true,1104808⟩,⟨true,1096367⟩⟩, ⟨⟨false,114403⟩,⟨false,116056⟩⟩,
        ⟨⟨true,12511⟩,⟨true,11639⟩⟩, ⟨⟨false,987⟩,⟨false,1780⟩⟩, ⟨⟨true,507⟩,⟨false,270⟩⟩,
        ⟨⟨true,253⟩,⟨false,519⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,1011158014830⟩,⟨false,1020975082935⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,1011158014830⟩,⟨false,1020975082935⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z107B1
