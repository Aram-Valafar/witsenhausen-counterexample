import Discharge.CalEarly.P3Z104D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z104B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z104D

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

private def midA : Iv := ⟨⟨false,22760339067801⟩,⟨false,22762379055723⟩⟩
private def halfA : Iv := ⟨⟨false,4017438487695⟩,⟨false,4017501948236⟩⟩
private def midB : Iv := ⟨⟨false,30774916391956⟩,⟨false,30775968116187⟩⟩
private def halfB : Iv := ⟨⟨false,3996087112229⟩,⟨false,3997138836460⟩⟩
private def midDiff : Iv := ⟨⟨true,8014577324157⟩,⟨true,8013589060461⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142658611313⟩,⟨true,4142599456335⟩⟩,
    ⟨⟨false,132082335495⟩,⟨false,132083266927⟩⟩, ⟨⟨false,1183110804⟩,⟨false,1183201764⟩⟩,
    ⟨⟨true,13609915⟩,⟨true,13609778⟩⟩, ⟨⟨true,1051063⟩,⟨true,1050970⟩⟩,
    ⟨⟨false,10866⟩,⟨false,10870⟩⟩, ⟨⟨false,1371⟩,⟨false,1375⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142602610175⟩,⟨false,4142655493163⟩⟩,
    ⟨⟨false,126747596325⟩,⟨false,126783636937⟩⟩, ⟨⟨false,1362409581⟩,⟨false,1363084683⟩⟩,
    ⟨⟨true,10745045⟩,⟨true,10731989⟩⟩, ⟨⟨true,1138009⟩,⟨true,1136702⟩⟩,
    ⟨⟨false,3606⟩,⟨false,3631⟩⟩, ⟨⟨false,1614⟩,⟨false,1624⟩⟩, ⟨⟨false,16⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1860527063347⟩,⟨false,1861141425458⟩⟩, [
        ⟨⟨false,1848831846953⟩,⟨false,1849452960308⟩⟩,
        ⟨⟨true,207557519089⟩,⟨true,207381131119⟩⟩,
        ⟨⟨false,23293649539⟩,⟨false,23325684137⟩⟩, ⟨⟨true,2624980842⟩,⟨true,2619976265⟩⟩,
        ⟨⟨false,295082067⟩,⟨false,295806628⟩⟩, ⟨⟨true,33378985⟩,⟨true,33278752⟩⟩,
        ⟨⟨false,3758037⟩,⟨false,3771516⟩⟩, ⟨⟨true,426718⟩,⟨true,424920⟩⟩,
        ⟨⟨false,48095⟩,⟨false,48353⟩⟩, ⟨⟨true,5504⟩,⟨true,5429⟩⟩,
        ⟨⟨false,594⟩,⟨false,649⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1860527063347⟩,⟨false,1861141425458⟩⟩,
        ⟨⟨true,208872905250⟩,⟨true,208696572480⟩⟩,
        ⟨⟨false,23441805933⟩,⟨false,23473915114⟩⟩, ⟨⟨true,2641707452⟩,⟨true,2636685178⟩⟩,
        ⟨⟨false,296968964⟩,⟨false,297696588⟩⟩, ⟨⟨true,33592817⟩,⟨true,33492110⟩⟩,
        ⟨⟨false,3782192⟩,⟨false,3795737⟩⟩, ⟨⟨true,429462⟩,⟨true,427656⟩⟩,
        ⟨⟨false,48404⟩,⟨false,48668⟩⟩, ⟨⟨true,5541⟩,⟨true,5465⟩⟩,
        ⟨⟨false,601⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3212154976289⟩,⟨false,3213164163225⟩⟩, [
        ⟨⟨false,3194012582724⟩,⟨false,3195033316636⟩⟩,
        ⟨⟨true,339023328334⟩,⟨true,338730336051⟩⟩,
        ⟨⟨false,36142629182⟩,⟨false,36193829136⟩⟩, ⟨⟨true,3886839735⟩,⟨true,3879179799⟩⟩,
        ⟨⟨false,418705108⟩,⟨false,419768344⟩⟩, ⟨⟨true,45578297⟩,⟨true,45436899⟩⟩,
        ⟨⟨false,4955833⟩,⟨false,4974185⟩⟩, ⟨⟨true,545501⟩,⟨true,543111⟩⟩,
        ⟨⟨false,59759⟩,⟨false,60121⟩⟩, ⟨⟨true,6695⟩,⟨true,6563⟩⟩,
        ⟨⟨false,684⟩,⟨false,789⟩⟩, ⟨⟨true,131⟩,⟨true,33⟩⟩], [
        ⟨⟨false,3212154976289⟩,⟨false,3213164163225⟩⟩,
        ⟨⟨true,340970464916⟩,⟨true,340677607253⟩⟩,
        ⟨⟨false,36352816315⟩,⟨false,36404122203⟩⟩, ⟨⟨true,3909674046⟩,⟨true,3901989396⟩⟩,
        ⟨⟨false,421193043⟩,⟨false,422260428⟩⟩, ⟨⟨true,45851592⟩,⟨true,45709571⟩⟩,
        ⟨⟨false,4985849⟩,⟨false,5004287⟩⟩, ⟨⟨true,548826⟩,⟨true,546429⟩⟩,
        ⟨⟨false,60126⟩,⟨false,60493⟩⟩, ⟨⟨true,6735⟩,⟨true,6603⟩⟩,
        ⟨⟨false,691⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4185926230865⟩,⟨false,4187182813954⟩⟩, [
        ⟨⟨false,4164418454833⟩,⟨false,4165689800156⟩⟩,
        ⟨⟨true,419691906619⟩,⟨true,419322161665⟩⟩,
        ⟨⟨false,42852846357⟩,⟨false,42915214195⟩⟩, ⟨⟨true,4448293082⟩,⟨true,4439292058⟩⟩,
        ⟨⟨false,465574388⟩,⟨false,466784945⟩⟩, ⟨⟨true,49525159⟩,⟨true,49368360⟩⟩,
        ⟨⟨false,5286381⟩,⟨false,5306315⟩⟩, ⟨⟨true,573529⟩,⟨true,570955⟩⟩,
        ⟨⟨false,62089⟩,⟨false,62513⟩⟩, ⟨⟨true,6921⟩,⟨true,6738⟩⟩,
        ⟨⟨false,677⟩,⟨false,830⟩⟩, ⟨⟨true,163⟩,⟨true,17⟩⟩], [
        ⟨⟨false,4185926230865⟩,⟨false,4187182813954⟩⟩,
        ⟨⟨true,421919896073⟩,⟨true,421550348428⟩⟩,
        ⟨⟨false,43086540214⟩,⟨false,43149026365⟩⟩, ⟨⟨true,4473101745⟩,⟨true,4464073447⟩⟩,
        ⟨⟨false,468228112⟩,⟨false,469443167⟩⟩, ⟨⟨true,49812467⟩,⟨true,49655005⟩⟩,
        ⟨⟨false,5317576⟩,⟨false,5337601⟩⟩, ⟨⟨true,576954⟩,⟨true,574370⟩⟩,
        ⟨⟨false,62465⟩,⟨false,62892⟩⟩, ⟨⟨true,6961⟩,⟨true,6781⟩⟩,
        ⟨⟨false,684⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4881647668412⟩,⟨false,4883054566386⟩⟩, [
        ⟨⟨false,4858506235028⟩,⟨false,4859929922576⟩⟩,
        ⟨⟨true,467207540127⟩,⟨true,466787357149⟩⟩,
        ⟨⟨false,46111096542⟩,⟨false,46179756652⟩⟩, ⟨⟨true,4673424580⟩,⟨true,4663789239⟩⟩,
        ⟨⟨false,481098868⟩,⟨false,482367602⟩⟩, ⟨⟨true,50607589⟩,⟨true,50445706⟩⟩,
        ⟨⟨false,5361389⟩,⟨false,5381780⟩⟩, ⟨⟨true,578828⟩,⟨true,576175⟩⟩,
        ⟨⟨false,62433⟩,⟨false,62908⟩⟩, ⟨⟨true,6970⟩,⟨true,6739⟩⟩,
        ⟨⟨false,661⟩,⟨false,862⟩⟩, ⟨⟨true,195⟩,⟨true,1⟩⟩], [
        ⟨⟨false,4881647668412⟩,⟨false,4883054566386⟩⟩,
        ⟨⟨true,469548052534⟩,⟨true,469128105317⟩⟩,
        ⟨⟨false,46352574319⟩,⟨false,46421357270⟩⟩, ⟨⟨true,4698774257⟩,⟨true,4689110814⟩⟩,
        ⟨⟨false,483790207⟩,⟨false,485063534⟩⟩, ⟨⟨true,50897534⟩,⟨true,50734979⟩⟩,
        ⟨⟨false,5392765⟩,⟨false,5413251⟩⟩, ⟨⟨true,582264⟩,⟨true,579601⟩⟩,
        ⟨⟨false,62811⟩,⟨false,63288⟩⟩, ⟨⟨true,7010⟩,⟨true,6782⟩⟩,
        ⟨⟨false,668⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5374585848922⟩,⟨false,5376080539012⟩⟩, [
        ⟨⟨false,5350729620696⟩,⟨false,5352242285377⟩⟩,
        ⟨⟨true,493648901143⟩,⟨true,493195557372⟩⟩,
        ⟨⟨false,47536751936⟩,⟨false,47608789913⟩⟩, ⟨⟨true,4751128053⟩,⟨true,4741219973⟩⟩,
        ⟨⟨false,485328887⟩,⟨false,486617593⟩⟩, ⟨⟨true,50841367⟩,⟨true,50678071⟩⟩,
        ⟨⟨false,5374206⟩,⟨false,5394725⟩⟩, ⟨⟨true,579571⟩,⟨true,576864⟩⟩,
        ⟨⟨false,62448⟩,⟨false,62972⟩⟩, ⟨⟨true,7002⟩,⟨true,6723⟩⟩,
        ⟨⟨false,645⟩,⟨false,894⟩⟩, ⟨⟨true,227⟩,⟨false,15⟩⟩], [
        ⟨⟨false,5374585848922⟩,⟨false,5376080539012⟩⟩,
        ⟨⟨true,496028216650⟩,⟨true,495575127751⟩⟩,
        ⟨⟨false,47780350567⟩,⟨false,47852512895⟩⟩, ⟨⟨true,4776594470⟩,⟨true,4766658055⟩⟩,
        ⟨⟨false,488026663⟩,⟨false,489319978⟩⟩, ⟨⟨true,51131672⟩,⟨true,50967699⟩⟩,
        ⟨⟨false,5405602⟩,⟨false,5426212⟩⟩, ⟨⟨true,583007⟩,⟨true,580290⟩⟩,
        ⟨⟨false,62826⟩,⟨false,63352⟩⟩, ⟨⟨true,7042⟩,⟨true,6766⟩⟩,
        ⟨⟨false,652⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5720946195586⟩,⟨false,5722489442065⟩⟩, [
        ⟨⟨false,5696824845872⟩,⟨false,5698386688896⟩⟩,
        ⟨⟨true,507115717377⟩,⟨true,506640500599⟩⟩,
        ⟨⟨false,48065321761⟩,⟨false,48139038507⟩⟩, ⟨⟨true,4772245875⟩,⟨true,4762237092⟩⟩,
        ⟨⟨false,486173513⟩,⟨false,487467721⟩⟩, ⟨⟨true,50875947⟩,⟨true,50712339⟩⟩,
        ⟨⟨false,5375586⟩,⟨false,5396166⟩⟩, ⟨⟨true,579655⟩,⟨true,576899⟩⟩,
        ⟨⟨false,62432⟩,⟨false,63004⟩⟩, ⟨⟨true,7034⟩,⟨true,6707⟩⟩,
        ⟨⟨false,629⟩,⟨false,926⟩⟩, ⟨⟨true,259⟩,⟨false,31⟩⟩], [
        ⟨⟨false,5720946195586⟩,⟨false,5722489442065⟩⟩,
        ⟨⟨true,509505567251⟩,⟨true,509030612645⟩⟩,
        ⟨⟨false,48309344043⟩,⟨false,48383185565⟩⟩, ⟨⟨true,4797729532⟩,⟨true,4787692368⟩⟩,
        ⟨⟨false,488871994⟩,⟨false,490170812⟩⟩, ⟨⟨true,51166282⟩,⟨true,51001994⟩⟩,
        ⟨⟨false,5406985⟩,⟨false,5427655⟩⟩, ⟨⟨true,583091⟩,⟨true,580325⟩⟩,
        ⟨⟨false,62810⟩,⟨false,63384⟩⟩, ⟨⟨true,7074⟩,⟨true,6750⟩⟩,
        ⟨⟨false,636⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5962293531185⟩,⟨false,5963861474326⟩⟩, [
        ⟨⟨false,5938100305834⟩,⟨false,5939687114350⟩⟩,
        ⟨⟨true,512914931127⟩,⟨true,512425198260⟩⟩,
        ⟨⟨false,48208420762⟩,⟨false,48282856749⟩⟩, ⟨⟨true,4775913524⟩,⟨true,4765876848⟩⟩,
        ⟨⟨false,486268329⟩,⟨false,487563559⟩⟩, ⟨⟨true,50878522⟩,⟨true,50714840⟩⟩,
        ⟨⟨false,5375629⟩,⟨false,5396258⟩⟩, ⟨⟨true,579687⟩,⟨true,576883⟩⟩,
        ⟨⟨false,62416⟩,⟨false,63036⟩⟩, ⟨⟨true,7066⟩,⟨true,6691⟩⟩,
        ⟨⟨false,613⟩,⟨false,958⟩⟩, ⟨⟨true,291⟩,⟨false,47⟩⟩], [
        ⟨⟨false,5962293531185⟩,⟨false,5963861474326⟩⟩,
        ⟨⟨true,515306607304⟩,⟨true,514817138324⟩⟩,
        ⟨⟨false,48452490671⟩,⟨false,48527051525⟩⟩, ⟨⟨true,4801398454⟩,⟨true,4791333389⟩⟩,
        ⟨⟨false,488966844⟩,⟨false,490266685⟩⟩, ⟨⟨true,51168858⟩,⟨true,51004495⟩⟩,
        ⟨⟨false,5407029⟩,⟨false,5427747⟩⟩, ⟨⟨true,583123⟩,⟨true,580309⟩⟩,
        ⟨⟨false,62794⟩,⟨false,63416⟩⟩, ⟨⟨true,7106⟩,⟨true,6734⟩⟩,
        ⟨⟨false,620⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6129070273379⟩,⟨false,6130648975850⟩⟩, [
        ⟨⟨false,6104868621564⟩,⟨false,6106466253428⟩⟩,
        ⟨⟨true,514431438411⟩,⟨true,513931988144⟩⟩,
        ⟨⟨false,48225108628⟩,⟨false,48299745408⟩⟩, ⟨⟨true,4776121738⟩,⟨true,4766081387⟩⟩,
        ⟨⟨false,486270966⟩,⟨false,487566298⟩⟩, ⟨⟨true,50878586⟩,⟨true,50714855⟩⟩,
        ⟨⟨false,5375613⟩,⟨false,5396290⟩⟩, ⟨⟨true,579719⟩,⟨true,576867⟩⟩,
        ⟨⟨false,62400⟩,⟨false,63068⟩⟩, ⟨⟨true,7098⟩,⟨true,6675⟩⟩,
        ⟨⟨false,597⟩,⟨false,990⟩⟩, ⟨⟨true,323⟩,⟨false,63⟩⟩], [
        ⟨⟨false,6129070273379⟩,⟨false,6130648975850⟩⟩,
        ⟨⟨true,516823217758⟩,⟨true,516324031418⟩⟩,
        ⟨⟨false,48469179876⟩,⟨false,48543941531⟩⟩, ⟨⟨true,4801606685⟩,⟨true,4791537944⟩⟩,
        ⟨⟨false,488969482⟩,⟨false,490269424⟩⟩, ⟨⟨true,51168922⟩,⟨true,51004510⟩⟩,
        ⟨⟨false,5407013⟩,⟨false,5427779⟩⟩, ⟨⟨true,583155⟩,⟨true,580293⟩⟩,
        ⟨⟨false,62778⟩,⟨false,63448⟩⟩, ⟨⟨true,7138⟩,⟨true,6718⟩⟩,
        ⟨⟨false,604⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6243357837748⟩,⟨false,6244943870541⟩⟩, [
        ⟨⟨false,6219153084370⟩,⟨false,6220758078158⟩⟩,
        ⟨⟨true,513755415409⟩,⟨true,513249379149⟩⟩,
        ⟨⟨false,48231236268⟩,⟨false,48305960514⟩⟩, ⟨⟨true,4776059108⟩,⟨true,4766017443⟩⟩,
        ⟨⟨false,486271634⟩,⟨false,487567028⟩⟩, ⟨⟨true,50878599⟩,⟨true,50714820⟩⟩,
        ⟨⟨false,5375597⟩,⟨false,5396322⟩⟩, ⟨⟨true,579736⟩,⟨true,576836⟩⟩,
        ⟨⟨false,62384⟩,⟨false,63100⟩⟩, ⟨⟨true,7115⟩,⟨true,6644⟩⟩,
        ⟨⟨false,581⟩,⟨false,1022⟩⟩, ⟨⟨true,340⟩,⟨false,94⟩⟩], [
        ⟨⟨false,6243357837748⟩,⟨false,6244943870541⟩⟩,
        ⟨⟨true,516147162964⟩,⟨true,515641390927⟩⟩,
        ⟨⟨false,48475307864⟩,⟨false,48550156985⟩⟩, ⟨⟨true,4801544051⟩,⟨true,4791473997⟩⟩,
        ⟨⟨false,488970150⟩,⟨false,490270155⟩⟩, ⟨⟨true,51168935⟩,⟨true,51004475⟩⟩,
        ⟨⟨false,5406997⟩,⟨false,5427811⟩⟩, ⟨⟨true,583172⟩,⟨true,580262⟩⟩,
        ⟨⟨false,62762⟩,⟨false,63480⟩⟩, ⟨⟨true,7155⟩,⟨true,6687⟩⟩,
        ⟨⟨false,588⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6321024002322⟩,⟨false,6322618297082⟩⟩, [
        ⟨⟨false,6296801318661⟩,⟨false,6298414661532⟩⟩,
        ⟨⟨true,512125504724⟩,⟨true,511614943746⟩⟩,
        ⟨⟨false,48266914314⟩,⟨false,48341819801⟩⟩, ⟨⟨true,4775248098⟩,⟨true,4765200139⟩⟩,
        ⟨⟨false,486290674⟩,⟨false,487586296⟩⟩, ⟨⟨true,50878162⟩,⟨true,50714330⟩⟩,
        ⟨⟨false,5375587⟩,⟨false,5396360⟩⟩, ⟨⟨true,579752⟩,⟨true,576804⟩⟩,
        ⟨⟨false,62368⟩,⟨false,63132⟩⟩, ⟨⟨true,7131⟩,⟨true,6612⟩⟩,
        ⟨⟨false,565⟩,⟨false,1054⟩⟩, ⟨⟨true,356⟩,⟨false,126⟩⟩], [
        ⟨⟨false,6321024002322⟩,⟨false,6322618297082⟩⟩,
        ⟨⟨true,514516844576⟩,⟨true,514006548963⟩⟩,
        ⟨⟨false,48510995487⟩,⟨false,48586025853⟩⟩, ⟨⟨true,4800732810⟩,⟨true,4790656460⟩⟩,
        ⟨⟨false,488989198⟩,⟨false,490289428⟩⟩, ⟨⟨true,51168497⟩,⟨true,51003985⟩⟩,
        ⟨⟨false,5406987⟩,⟨false,5427849⟩⟩, ⟨⟨true,583188⟩,⟨true,580230⟩⟩,
        ⟨⟨false,62746⟩,⟨false,63512⟩⟩, ⟨⟨true,7171⟩,⟨true,6655⟩⟩,
        ⟨⟨false,572⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6373365158842⟩,⟨false,6374967248716⟩⟩, [
        ⟨⟨false,6349107715822⟩,⟨false,6350728954796⟩⟩,
        ⟨⟨true,510235506699⟩,⟨true,509721802462⟩⟩,
        ⟨⟨false,48336199563⟩,⟨false,48411321341⟩⟩, ⟨⟨true,4772672255⟩,⟨true,4762612497⟩⟩,
        ⟨⟨false,486387714⟩,⟨false,487683965⟩⟩, ⟨⟨true,50874481⟩,⟨true,50710574⟩⟩,
        ⟨⟨false,5375706⟩,⟨false,5396529⟩⟩, ⟨⟨true,579768⟩,⟨true,576772⟩⟩,
        ⟨⟨false,62352⟩,⟨false,63164⟩⟩, ⟨⟨true,7147⟩,⟨true,6580⟩⟩,
        ⟨⟨false,549⟩,⟨false,1086⟩⟩, ⟨⟨true,372⟩,⟨false,158⟩⟩], [
        ⟨⟨false,6373365158842⟩,⟨false,6374967248716⟩⟩,
        ⟨⟨true,512625554293⟩,⟨true,512112117268⟩⟩,
        ⟨⟨false,48580329437⟩,⟨false,48655576080⟩⟩, ⟨⟨true,4798155110⟩,⟨true,4788066958⟩⟩,
        ⟨⟨false,489086305⟩,⟨false,490387172⟩⟩, ⟨⟨true,51164814⟩,⟨true,51000226⟩⟩,
        ⟨⟨false,5407106⟩,⟨false,5428018⟩⟩, ⟨⟨true,583204⟩,⟨true,580198⟩⟩,
        ⟨⟨false,62730⟩,⟨false,63544⟩⟩, ⟨⟨true,7187⟩,⟨true,6623⟩⟩,
        ⟨⟨false,556⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6408346249339⟩,⟨false,6409955048314⟩⟩, [
        ⟨⟨false,6384042298759⟩,⟨false,6385670340010⟩⟩,
        ⟨⟨true,508441917656⟩,⟨true,507926008714⟩⟩,
        ⟨⟨false,48428951477⟩,⟨false,48504286316⟩⟩, ⟨⟨true,4767841160⟩,⟨true,4757765425⟩⟩,
        ⟨⟨false,486641102⟩,⟨false,487938487⟩⟩, ⟨⟨true,50861121⟩,⟨true,50697096⟩⟩,
        ⟨⟨false,5376393⟩,⟨false,5397271⟩⟩, ⟨⟨true,579753⟩,⟨true,576709⟩⟩,
        ⟨⟨false,62336⟩,⟨false,63196⟩⟩, ⟨⟨true,7163⟩,⟨true,6548⟩⟩,
        ⟨⟨false,533⟩,⟨false,1118⟩⟩, ⟨⟨true,388⟩,⟨false,190⟩⟩], [
        ⟨⟨false,6408346249339⟩,⟨false,6409955048314⟩⟩,
        ⟨⟨true,510829542954⟩,⟨true,510313903382⟩⟩,
        ⟨⟨false,48673208416⟩,⟨false,48748668123⟩⟩, ⟨⟨true,4793317305⟩,⟨true,4783213168⟩⟩,
        ⟨⟨false,489340052⟩,⟨false,490642050⟩⟩, ⟨⟨true,51151436⟩,⟨true,50986728⟩⟩,
        ⟨⟨false,5407794⟩,⟨false,5428761⟩⟩, ⟨⟨true,583189⟩,⟨true,580135⟩⟩,
        ⟨⟨false,62714⟩,⟨false,63576⟩⟩, ⟨⟨true,7203⟩,⟨true,6591⟩⟩,
        ⟨⟨false,540⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6431530974196⟩,⟨false,6433145220839⟩⟩, [
        ⟨⟨false,6407175331211⟩,⟨false,6408808896464⟩⟩,
        ⟨⟨true,506900917605⟩,⟨true,506383450916⟩⟩,
        ⟨⟨false,48532047396⟩,⟨false,48607573064⟩⟩, ⟨⟨true,4760913848⟩,⟨true,4750819703⟩⟩,
        ⟨⟨false,487108556⟩,⟨false,488407583⟩⟩, ⟨⟨true,50829464⟩,⟨true,50665259⟩⟩,
        ⟨⟨false,5378523⟩,⟨false,5399461⟩⟩, ⟨⟨true,579631⟩,⟨true,576538⟩⟩,
        ⟨⟨false,62322⟩,⟨false,63230⟩⟩, ⟨⟨true,7179⟩,⟨true,6516⟩⟩,
        ⟨⟨false,517⟩,⟨false,1150⟩⟩, ⟨⟨true,404⟩,⟨false,222⟩⟩], [
        ⟨⟨false,6431530974196⟩,⟨false,6433145220839⟩⟩,
        ⟨⟨true,509285069638⟩,⟨true,508767874399⟩⟩,
        ⟨⟨false,48776538724⟩,⟨false,48852189298⟩⟩, ⟨⟨true,4786374106⟩,⟨true,4776251548⟩⟩,
        ⟨⟨false,489808586⟩,⟨false,491112229⟩⟩, ⟨⟨true,51119705⟩,⟨true,50954817⟩⟩,
        ⟨⟨false,5409932⟩,⟨false,5430957⟩⟩, ⟨⟨true,583066⟩,⟨true,579964⟩⟩,
        ⟨⟨false,62700⟩,⟨false,63610⟩⟩, ⟨⟨true,7219⟩,⟨true,6559⟩⟩,
        ⟨⟨false,524⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6446769716342⟩,⟨false,6448388206314⟩⟩, [
        ⟨⟨false,6422362770333⟩,⟨false,6424000636569⟩⟩,
        ⟨⟨true,505656274878⟩,⟨true,505137691450⟩⟩,
        ⟨⟨false,48634340279⟩,⟨false,48710027608⟩⟩, ⟨⟨true,4752482368⟩,⟨true,4742369254⟩⟩,
        ⟨⟨false,487805519⟩,⟨false,489106587⟩⟩, ⟨⟨true,50771711⟩,⟨true,50607253⟩⟩,
        ⟨⟨false,5383301⟩,⟨false,5404307⟩⟩, ⟨⟨true,579254⟩,⟨true,576112⟩⟩,
        ⟨⟨false,62332⟩,⟨false,63288⟩⟩, ⟨⟨true,7195⟩,⟨true,6484⟩⟩,
        ⟨⟨false,501⟩,⟨false,1182⟩⟩, ⟨⟨true,420⟩,⟨false,254⟩⟩], [
        ⟨⟨false,6446769716342⟩,⟨false,6448388206314⟩⟩,
        ⟨⟨true,508036198209⟩,⟨true,507517888190⟩⟩,
        ⟨⟨false,48879181159⟩,⟨false,48954993476⟩⟩, ⟨⟨true,4777913646⟩,⟨true,4767772096⟩⟩,
        ⟨⟨false,490507955⟩,⟨false,491813647⟩⟩, ⟨⟨true,51061749⟩,⟨true,50896609⟩⟩,
        ⟨⟨false,5414727⟩,⟨false,5435822⟩⟩, ⟨⟨true,582689⟩,⟨true,579537⟩⟩,
        ⟨⟨false,62710⟩,⟨false,63668⟩⟩, ⟨⟨true,7235⟩,⟨true,6527⟩⟩,
        ⟨⟨false,508⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6456702588955⟩,⟨false,6458324279870⟩⟩, [
        ⟨⟨false,6432248534776⟩,⟨false,6433889642750⟩⟩,
        ⟨⟨true,504693870780⟩,⟨true,504174474091⟩⟩,
        ⟨⟨false,48728224443⟩,⟨false,48804043773⟩⟩, ⟨⟨true,4743304912⟩,⟨true,4733173629⟩⟩,
        ⟨⟨false,488704497⟩,⟨false,490007859⟩⟩, ⟨⟨true,50683492⟩,⟨true,50518718⟩⟩,
        ⟨⟨false,5391955⟩,⟨false,5413043⟩⟩, ⟨⟨true,578424⟩,⟨true,575231⟩⟩,
        ⟨⟨false,62393⟩,⟨false,63397⟩⟩, ⟨⟨true,7211⟩,⟨true,6452⟩⟩,
        ⟨⟨false,485⟩,⟨false,1214⟩⟩, ⟨⟨true,436⟩,⟨false,286⟩⟩], [
        ⟨⟨false,6456702588955⟩,⟨false,6458324279870⟩⟩,
        ⟨⟨true,507069189044⟩,⟨true,506550067232⟩⟩,
        ⟨⟨false,48973516408⟩,⟨false,49049460854⟩⟩, ⟨⟨true,4768691913⟩,⟨true,4758532153⟩⟩,
        ⟨⟨false,491411288⟩,⟨false,492719281⟩⟩, ⟨⟨true,50973102⟩,⟨true,50807643⟩⟩,
        ⟨⟨false,5423424⟩,⟨false,5444600⟩⟩, ⟨⟨true,581855⟩,⟨true,578651⟩⟩,
        ⟨⟨false,62771⟩,⟨false,63777⟩⟩, ⟨⟨true,7251⟩,⟨true,6495⟩⟩,
        ⟨⟨false,492⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6463123241684⟩,⟨false,6464747284945⟩⟩, [
        ⟨⟨false,6438628355208⟩,⟨false,6440271842683⟩⟩,
        ⟨⟨true,503974127230⟩,⟨true,503454140630⟩⟩,
        ⟨⟨false,48809547856⟩,⟨false,48885472027⟩⟩, ⟨⟨true,4734102099⟩,⟨true,4723954325⟩⟩,
        ⟨⟨false,489747525⟩,⟨false,491053303⟩⟩, ⟨⟨true,50565113⟩,⟨true,50399967⟩⟩,
        ⟨⟨false,5405393⟩,⟨false,5426573⟩⟩, ⟨⟨true,576917⟩,⟨true,573668⟩⟩,
        ⟨⟨false,62543⟩,⟨false,63595⟩⟩, ⟨⟨true,7215⟩,⟨true,6408⟩⟩,
        ⟨⟨false,469⟩,⟨false,1246⟩⟩, ⟨⟨true,452⟩,⟨false,318⟩⟩], [
        ⟨⟨false,6463123241684⟩,⟨false,6464747284945⟩⟩,
        ⟨⟨true,506344824660⟩,⟨true,505825113843⟩⟩,
        ⟨⟨false,49055363544⟩,⟨false,49131412997⟩⟩, ⟨⟨true,4759429647⟩,⟨true,4749253350⟩⟩,
        ⟨⟨false,492461074⟩,⟨false,493771488⟩⟩, ⟨⟨true,50853952⟩,⟨true,50688120⟩⟩,
        ⟨⟨false,5436949⟩,⟨false,5458216⟩⟩, ⟨⟨true,580335⟩,⟨true,577080⟩⟩,
        ⟨⟨false,62923⟩,⟨false,63979⟩⟩, ⟨⟨true,7255⟩,⟨true,6451⟩⟩,
        ⟨⟨false,476⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,4981803059047⟩,⟨false,4987801370454⟩⟩, [
        ⟨⟨false,4952974804923⟩,⟨false,4958978390613⟩⟩,
        ⟨⟨true,533916560190⟩,⟨true,532855537188⟩⟩,
        ⟨⟨false,57403557684⟩,⟨false,57563191245⟩⟩, ⟨⟨true,6214423967⟩,⟨true,6192247422⟩⟩,
        ⟨⟨false,668853965⟩,⟨false,671792014⟩⟩, ⟨⟨true,72717576⟩,⟨true,72340297⟩⟩,
        ⟨⟨false,7834050⟩,⟨false,7881469⟩⟩, ⟨⟨true,855333⟩,⟨true,849442⟩⟩,
        ⟨⟨false,92201⟩,⟨false,92956⟩⟩, ⟨⟨true,10133⟩,⟨true,10004⟩⟩,
        ⟨⟨false,1067⟩,⟨false,1126⟩⟩, ⟨⟨true,145⟩,⟨true,93⟩⟩], [
        ⟨⟨false,4981803059047⟩,⟨false,4987801370454⟩⟩,
        ⟨⟨true,537028265039⟩,⟨true,535965327139⟩⟩,
        ⟨⟨false,57739463335⟩,⟨false,57899575581⟩⟩, ⟨⟨true,6250835889⟩,⟨true,6228577778⟩⟩,
        ⟨⟨false,672788373⟩,⟨false,675738528⟩⟩, ⟨⟨true,73145867⟩,⟨true,72766916⟩⟩,
        ⟨⟨false,7880366⟩,⟨false,7928006⟩⟩, ⟨⟨true,860396⟩,⟨true,854475⟩⟩,
        ⟨⟨false,92750⟩,⟨false,93509⟩⟩, ⟨⟨true,10196⟩,⟨true,10062⟩⟩,
        ⟨⟨false,1071⟩,⟨false,1134⟩⟩, ⟨⟨true,146⟩,⟨true,93⟩⟩, ⟨⟨true,13⟩,⟨false,39⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8156692896024⟩,⟨false,8166041300154⟩⟩, [
        ⟨⟨false,8113900064743⟩,⟨false,8123259890096⟩⟩,
        ⟨⟨true,830771569895⟩,⟨true,829144547917⟩⟩,
        ⟨⟨false,85226125481⟩,⟨false,85462899207⟩⟩, ⟨⟨true,8841250787⟩,⟨true,8809524302⟩⟩,
        ⟨⟨false,915493036⟩,⟨false,919550636⟩⟩, ⟨⟨true,96126395⟩,⟨true,95622347⟩⟩,
        ⟨⟨false,10035515⟩,⟨false,10096971⟩⟩, ⟨⟨true,1065382⟩,⟨true,1057934⟩⟩,
        ⟨⟨false,111963⟩,⟨false,112918⟩⟩, ⟨⟨true,12054⟩,⟨true,11861⟩⟩,
        ⟨⟨false,1220⟩,⟨false,1331⟩⟩, ⟨⟨true,187⟩,⟨true,84⟩⟩], [
        ⟨⟨false,8156692896024⟩,⟨false,8166041300154⟩⟩,
        ⟨⟨true,835197506732⟩,⟨true,833567999031⟩⟩,
        ⟨⟨false,85685824887⟩,⟨false,85923241067⟩⟩, ⟨⟨true,8889374597⟩,⟨true,8857540539⟩⟩,
        ⟨⟨false,920532430⟩,⟨false,924605612⟩⟩, ⟨⟨true,96659775⟩,⟨true,96153621⟩⟩,
        ⟨⟨false,10091757⟩,⟨false,10153489⟩⟩, ⟨⟨true,1071395⟩,⟨true,1063911⟩⟩,
        ⟨⟨false,112603⟩,⟨false,113559⟩⟩, ⟨⟨true,12127⟩,⟨true,11925⟩⟩,
        ⟨⟨false,1225⟩,⟨false,1341⟩⟩, ⟨⟨true,188⟩,⟨true,84⟩⟩, ⟨⟨true,29⟩,⟨false,71⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10163413318391⟩,⟨false,10174580594658⟩⟩, [
        ⟨⟨false,10114212622158⟩,⟨false,10125396049967⟩⟩,
        ⟨⟨true,990707327639⟩,⟨true,988783984745⟩⟩,
        ⟨⟨false,97998468479⟩,⟨false,98271250170⟩⟩, ⟨⟨true,9869550046⟩,⟨true,9833929810⟩⟩,
        ⟨⟨false,997854532⟩,⟨false,1002307635⟩⟩, ⟨⟨true,102802565⟩,⟨true,102259845⟩⟩,
        ⟨⟨false,10571652⟩,⟨false,10636820⟩⟩, ⟨⟨true,1109149⟩,⟨true,1101325⟩⟩,
        ⟨⟨false,115461⟩,⟨false,116494⟩⟩, ⟨⟨true,12367⟩,⟨true,12122⟩⟩,
        ⟨⟨false,1218⟩,⟨false,1378⟩⟩, ⟨⟨true,219⟩,⟨true,68⟩⟩], [
        ⟨⟨false,10163413318391⟩,⟨false,10174580594658⟩⟩,
        ⟨⟨true,995647335300⟩,⟨true,993721381866⟩⟩,
        ⟨⟨false,98499489075⟩,⟨false,98772964542⟩⟩, ⟨⟨true,9921011479⟩,⟨true,9885276142⟩⟩,
        ⟨⟨false,1003162921⟩,⟨false,1007632496⟩⟩, ⟨⟨true,103357816⟩,⟨true,102812894⟩⟩,
        ⟨⟨false,10629663⟩,⟨false,10695118⟩⟩, ⟨⟨true,1115307⟩,⟨true,1107445⟩⟩,
        ⟨⟨false,116115⟩,⟨false,117147⟩⟩, ⟨⟨true,12440⟩,⟨true,12188⟩⟩,
        ⟨⟨false,1223⟩,⟨false,1390⟩⟩, ⟨⟨true,220⟩,⟨true,68⟩⟩, ⟨⟨true,45⟩,⟨false,103⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11421356958072⟩,⟨false,11433477332655⟩⟩, [
        ⟨⟨false,11369420251097⟩,⟨false,11381559809871⟩⟩,
        ⟨⟨true,1073452753066⟩,⟨true,1071376698232⟩⟩,
        ⟨⟨false,103453347498⟩,⟨false,103742288966⟩⟩,
        ⟨⟨true,10232619188⟩,⟨true,10195515542⟩⟩, ⟨⟨false,1021908113⟩,⟨false,1026487995⟩⟩,
        ⟨⟨true,104418592⟩,⟨true,103865459⟩⟩, ⟨⟨false,10679172⟩,⟨false,10745199⟩⟩,
        ⟨⟨true,1116459⟩,⟨true,1108530⟩⟩, ⟨⟨false,115923⟩,⟨false,117010⟩⟩,
        ⟨⟨true,12425⟩,⟨true,12130⟩⟩, ⟨⟨false,1202⟩,⟨false,1410⟩⟩, ⟨⟨true,251⟩,⟨true,52⟩⟩], [
        ⟨⟨false,11421356958072⟩,⟨false,11433477332655⟩⟩,
        ⟨⟨true,1078574128621⟩,⟨true,1076495457277⟩⟩,
        ⟨⟨false,103966432810⟩,⟨false,104256082532⟩⟩,
        ⟨⟨true,10284887900⟩,⟨true,10247667224⟩⟩, ⟨⟨false,1027270441⟩,⟨false,1031866985⟩⟩,
        ⟨⟨true,104977486⟩,⟨true,104422132⟩⟩, ⟨⟨false,10737428⟩,⟨false,10803744⟩⟩,
        ⟨⟨true,1122635⟩,⟨true,1114666⟩⟩, ⟨⟨false,116578⟩,⟨false,117664⟩⟩,
        ⟨⟨true,12498⟩,⟨true,12196⟩⟩, ⟨⟨false,1207⟩,⟨false,1422⟩⟩, ⟨⟨true,252⟩,⟨true,52⟩⟩,
        ⟨⟨true,61⟩,⟨false,135⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12203437712956⟩,⟨false,12216034377714⟩⟩, [
        ⟨⟨false,12150446994441⟩,⟨false,12163064525070⟩⟩,
        ⟨⟨true,1113920089631⟩,⟨true,1111766447313⟩⟩,
        ⟨⟨false,105554802152⟩,⟨false,105850615181⟩⟩,
        ⟨⟨true,10343115729⟩,⟨true,10305499617⟩⟩, ⟨⟨false,1027697103⟩,⟨false,1032312270⟩⟩,
        ⟨⟨true,104727288⟩,⟨true,104171801⟩⟩, ⟨⟨false,10695453⟩,⟨false,10761660⟩⟩,
        ⟨⟨true,1117364⟩,⟨true,1109378⟩⟩, ⟨⟨false,115945⟩,⟨false,117081⟩⟩,
        ⟨⟨true,12457⟩,⟨true,12114⟩⟩, ⟨⟨false,1186⟩,⟨false,1442⟩⟩, ⟨⟨true,283⟩,⟨true,36⟩⟩], [
        ⟨⟨false,12203437712956⟩,⟨false,12216034377714⟩⟩,
        ⟨⟨true,1119096618188⟩,⟨true,1116940370347⟩⟩,
        ⟨⟨false,106070791023⟩,⟨false,106367315896⟩⟩,
        ⟨⟨true,10395538520⟩,⟨true,10357804965⟩⟩, ⟨⟨false,1033067605⟩,⟨false,1037699465⟩⟩,
        ⟨⟨true,105286621⟩,⟨true,104728914⟩⟩, ⟨⟨false,10753735⟩,⟨false,10820230⟩⟩,
        ⟨⟨true,1123541⟩,⟨true,1115515⟩⟩, ⟨⟨false,116601⟩,⟨false,117735⟩⟩,
        ⟨⟨true,12530⟩,⟨true,12180⟩⟩, ⟨⟨false,1191⟩,⟨false,1454⟩⟩, ⟨⟨true,284⟩,⟨true,36⟩⟩,
        ⟨⟨true,77⟩,⟨false,167⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12685672033641⟩,⟨false,12698490724173⟩⟩, [
        ⟨⟨false,12632336431703⟩,⟨false,12645176788665⟩⟩,
        ⟨⟨true,1132053366701⟩,⟨true,1129860609736⟩⟩,
        ⟨⟨false,106242161732⟩,⟨false,106540674627⟩⟩,
        ⟨⟨true,10369668720⟩,⟨true,10331900471⟩⟩, ⟨⟨false,1028721642⟩,⟨false,1033344690⟩⟩,
        ⟨⟨true,104767831⟩,⟨true,104211928⟩⟩, ⟨⟨false,10697015⟩,⟨false,10763286⟩⟩,
        ⟨⟨true,1117452⟩,⟨true,1109417⟩⟩, ⟨⟨false,115929⟩,⟨false,117113⟩⟩,
        ⟨⟨true,12489⟩,⟨true,12098⟩⟩, ⟨⟨false,1170⟩,⟨false,1474⟩⟩, ⟨⟨true,315⟩,⟨true,20⟩⟩], [
        ⟨⟨false,12685672033641⟩,⟨false,12698490724173⟩⟩,
        ⟨⟨true,1137243135673⟩,⟨true,1135047779284⟩⟩,
        ⟨⟨false,106758664663⟩,⟨false,107057890156⟩⟩,
        ⟨⟨true,10422111717⟩,⟨true,10384225965⟩⟩, ⟨⟨false,1034092939⟩,⟨false,1038732690⟩⟩,
        ⟨⟨true,105327197⟩,⟨true,104769074⟩⟩, ⟨⟨false,10755299⟩,⟨false,10821859⟩⟩,
        ⟨⟨true,1123629⟩,⟨true,1115554⟩⟩, ⟨⟨false,116585⟩,⟨false,117767⟩⟩,
        ⟨⟨true,12562⟩,⟨true,12164⟩⟩, ⟨⟨false,1175⟩,⟨false,1486⟩⟩, ⟨⟨true,316⟩,⟨true,20⟩⟩,
        ⟨⟨true,93⟩,⟨false,199⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,12980576081173⟩,⟨false,12993486747563⟩⟩, [
        ⟨⟨false,12927157567261⟩,⟨false,12940090203739⟩⟩,
        ⟨⟨true,1138943827275⟩,⟨true,1136731264765⟩⟩,
        ⟨⟨false,106407196495⟩,⟨false,106706628927⟩⟩,
        ⟨⟨true,10373774567⟩,⟨true,10335972158⟩⟩, ⟨⟨false,1028824427⟩,⟨false,1033448674⟩⟩,
        ⟨⟨true,104770534⟩,⟨true,104214554⟩⟩, ⟨⟨false,10697060⟩,⟨false,10763380⟩⟩,
        ⟨⟨true,1117484⟩,⟨true,1109401⟩⟩, ⟨⟨false,115913⟩,⟨false,117145⟩⟩,
        ⟨⟨true,12521⟩,⟨true,12082⟩⟩, ⟨⟨false,1154⟩,⟨false,1506⟩⟩, ⟨⟨true,347⟩,⟨true,4⟩⟩], [
        ⟨⟨false,12980576081173⟩,⟨false,12993486747563⟩⟩,
        ⟨⟨true,1144135640225⟩,⟨true,1141920479743⟩⟩,
        ⟨⟨false,106923751064⟩,⟨false,107223896218⟩⟩,
        ⟨⟨true,10426218899⟩,⟨true,10388298982⟩⟩, ⟨⟨false,1034195761⟩,⟨false,1038836706⟩⟩,
        ⟨⟨true,105329900⟩,⟨true,104771700⟩⟩, ⟨⟨false,10755344⟩,⟨false,10821953⟩⟩,
        ⟨⟨true,1123661⟩,⟨true,1115538⟩⟩, ⟨⟨false,116569⟩,⟨false,117799⟩⟩,
        ⟨⟨true,12594⟩,⟨true,12148⟩⟩, ⟨⟨false,1159⟩,⟨false,1518⟩⟩, ⟨⟨true,348⟩,⟨true,4⟩⟩,
        ⟨⟨true,109⟩,⟨false,231⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13159438644301⟩,⟨false,13172378541155⟩⟩, [
        ⟨⟨false,13106011323650⟩,⟨false,13118973253232⟩⟩,
        ⟨⟨true,1140560622342⟩,⟨true,1138337794610⟩⟩,
        ⟨⟨false,106424641663⟩,⟨false,106724284169⟩⟩,
        ⟨⟨true,10373986952⟩,⟨true,10336180771⟩⟩, ⟨⟨false,1028827047⟩,⟨false,1033451394⟩⟩,
        ⟨⟨true,104770597⟩,⟨true,104214568⟩⟩, ⟨⟨false,10697044⟩,⟨false,10763412⟩⟩,
        ⟨⟨true,1117516⟩,⟨true,1109385⟩⟩, ⟨⟨false,115897⟩,⟨false,117177⟩⟩,
        ⟨⟨true,12553⟩,⟨true,12066⟩⟩, ⟨⟨false,1138⟩,⟨false,1538⟩⟩, ⟨⟨true,379⟩,⟨false,12⟩⟩], [
        ⟨⟨false,13159438644301⟩,⟨false,13172378541155⟩⟩,
        ⟨⟨true,1145752540543⟩,⟨true,1143527114841⟩⟩,
        ⟨⟨false,106941197562⟩,⟨false,107241552797⟩⟩,
        ⟨⟨true,10426431303⟩,⟨true,10388507612⟩⟩, ⟨⟨false,1034198381⟩,⟨false,1038839427⟩⟩,
        ⟨⟨true,105329963⟩,⟨true,104771714⟩⟩, ⟨⟨false,10755328⟩,⟨false,10821985⟩⟩,
        ⟨⟨true,1123693⟩,⟨true,1115522⟩⟩, ⟨⟨false,116553⟩,⟨false,117831⟩⟩,
        ⟨⟨true,12626⟩,⟨true,12132⟩⟩, ⟨⟨false,1143⟩,⟨false,1550⟩⟩, ⟨⟨true,380⟩,⟨false,12⟩⟩,
        ⟨⟨true,125⟩,⟨false,263⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13267021746285⟩,⟨false,13279978224505⟩⟩, [
        ⟨⟨false,13213591928454⟩,⟨false,13226570465439⟩⟩,
        ⟨⟨true,1139983535706⟩,⟨true,1137754723615⟩⟩,
        ⟨⟨false,106429573909⟩,⟨false,106729288360⟩⟩,
        ⟨⟨true,10373939454⟩,⟨true,10336132252⟩⟩, ⟨⟨false,1028827521⟩,⟨false,1033451923⟩⟩,
        ⟨⟨true,104770612⟩,⟨true,104214535⟩⟩, ⟨⟨false,10697028⟩,⟨false,10763444⟩⟩,
        ⟨⟨true,1117533⟩,⟨true,1109354⟩⟩, ⟨⟨false,115881⟩,⟨false,117209⟩⟩,
        ⟨⟨true,12570⟩,⟨true,12035⟩⟩, ⟨⟨false,1122⟩,⟨false,1570⟩⟩, ⟨⟨true,396⟩,⟨false,43⟩⟩], [
        ⟨⟨false,13267021746285⟩,⟨false,13279978224505⟩⟩,
        ⟨⟨true,1145175429792⟩,⟨true,1142944019955⟩⟩,
        ⟨⟨false,106946130060⟩,⟨false,107246557240⟩⟩,
        ⟨⟨true,10426383802⟩,⟨true,10388459091⟩⟩, ⟨⟨false,1034198855⟩,⟨false,1038839956⟩⟩,
        ⟨⟨true,105329978⟩,⟨true,104771681⟩⟩, ⟨⟨false,10755312⟩,⟨false,10822017⟩⟩,
        ⟨⟨true,1123710⟩,⟨true,1115491⟩⟩, ⟨⟨false,116537⟩,⟨false,117863⟩⟩,
        ⟨⟨true,12643⟩,⟨true,12101⟩⟩, ⟨⟨false,1127⟩,⟨false,1582⟩⟩, ⟨⟨true,397⟩,⟨false,43⟩⟩,
        ⟨⟨true,141⟩,⟨false,295⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13331194166274⟩,⟨false,13344170687036⟩⟩, [
        ⟨⟨false,13277751089571⟩,⟨false,13290749737013⟩⟩,
        ⟨⟨true,1138710442664⟩,⟨true,1136477608085⟩⟩,
        ⟨⟨false,106455946012⟩,⟨false,106755809579⟩⟩,
        ⟨⟨true,10373371403⟩,⟨true,10335559415⟩⟩, ⟨⟨false,1028840167⟩,⟨false,1033464746⟩⟩,
        ⟨⟨true,104770346⟩,⟨true,104214218⟩⟩, ⟨⟨false,10697014⟩,⟨false,10763478⟩⟩,
        ⟨⟨true,1117549⟩,⟨true,1109322⟩⟩, ⟨⟨false,115865⟩,⟨false,117241⟩⟩,
        ⟨⟨true,12586⟩,⟨true,12003⟩⟩, ⟨⟨false,1106⟩,⟨false,1602⟩⟩, ⟨⟨true,412⟩,⟨false,75⟩⟩], [
        ⟨⟨false,13331194166274⟩,⟨false,13344170687036⟩⟩,
        ⟨⟨true,1143902051111⟩,⟨true,1141666619551⟩⟩,
        ⟨⟨false,106972508532⟩,⟨false,107273084825⟩⟩,
        ⟨⟨true,10425815607⟩,⟨true,10387886109⟩⟩, ⟨⟨false,1034211503⟩,⟨false,1038852784⟩⟩,
        ⟨⟨true,105329712⟩,⟨true,104771364⟩⟩, ⟨⟨false,10755298⟩,⟨false,10822051⟩⟩,
        ⟨⟨true,1123726⟩,⟨true,1115459⟩⟩, ⟨⟨false,116521⟩,⟨false,117895⟩⟩,
        ⟨⟨true,12659⟩,⟨true,12069⟩⟩, ⟨⟨false,1111⟩,⟨false,1614⟩⟩, ⟨⟨true,413⟩,⟨false,75⟩⟩,
        ⟨⟨true,157⟩,⟨false,327⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13369157813141⟩,⟨false,13382152364183⟩⟩, [
        ⟨⟨false,13315691873220⟩,⟨false,13328708620934⟩⟩,
        ⟨⟨true,1137405346528⟩,⟨true,1135169691257⟩⟩,
        ⟨⟨false,106501499778⟩,⟨false,106801539691⟩⟩,
        ⟨⟨true,10371758370⟩,⟨true,10333937528⟩⟩, ⟨⟨false,1028898055⟩,⟨false,1033523087⟩⟩,
        ⟨⟨true,104768264⟩,⟨true,104212071⟩⟩, ⟨⟨false,10697068⟩,⟨false,10763581⟩⟩,
        ⟨⟨true,1117565⟩,⟨true,1109290⟩⟩, ⟨⟨false,115849⟩,⟨false,117273⟩⟩,
        ⟨⟨true,12602⟩,⟨true,11971⟩⟩, ⟨⟨false,1090⟩,⟨false,1634⟩⟩, ⟨⟨true,428⟩,⟨false,107⟩⟩], [
        ⟨⟨false,13369157813141⟩,⟨false,13382152364183⟩⟩,
        ⟨⟨true,1142596145467⟩,⟨true,1140357894249⟩⟩,
        ⟨⟨false,107018091364⟩,⟨false,107318844005⟩⟩,
        ⟨⟨true,10424201519⟩,⟨true,10386263161⟩⟩, ⟨⟨false,1034269430⟩,⟨false,1038911165⟩⟩,
        ⟨⟨true,105327629⟩,⟨true,104769213⟩⟩, ⟨⟨false,10755352⟩,⟨false,10822154⟩⟩,
        ⟨⟨true,1123742⟩,⟨true,1115427⟩⟩, ⟨⟨false,116505⟩,⟨false,117927⟩⟩,
        ⟨⟨true,12675⟩,⟨true,12037⟩⟩, ⟨⟨false,1095⟩,⟨false,1646⟩⟩, ⟨⟨true,429⟩,⟨false,107⟩⟩,
        ⟨⟨true,173⟩,⟨false,359⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13391432037236⟩,⟨false,13404440887538⟩⟩, [
        ⟨⟨false,13337939075057⟩,⟨false,13350970177276⟩⟩,
        ⟨⟨true,1136314561953⟩,⟨true,1134076886349⟩⟩,
        ⟨⟨false,106555369942⟩,⟨false,106855580793⟩⟩,
        ⟨⟨true,10369078454⟩,⟨true,10331245710⟩⟩, ⟨⟨false,1029032314⟩,⟨false,1033658148⟩⟩,
        ⟨⟨true,104761513⟩,⟨true,104205225⟩⟩, ⟨⟨false,10697386⟩,⟨false,10763953⟩⟩,
        ⟨⟨true,1117573⟩,⟨true,1109250⟩⟩, ⟨⟨false,115833⟩,⟨false,117305⟩⟩,
        ⟨⟨true,12618⟩,⟨true,11939⟩⟩, ⟨⟨false,1074⟩,⟨false,1666⟩⟩, ⟨⟨true,444⟩,⟨false,139⟩⟩], [
        ⟨⟨false,13391432037236⟩,⟨false,13404440887538⟩⟩,
        ⟨⟨true,1141504016657⟩,⟨true,1139263746016⟩⟩,
        ⟨⟨false,107072028882⟩,⟨false,107372952500⟩⟩,
        ⟨⟨true,10421518202⟩,⟨true,10383567939⟩⟩, ⟨⟨false,1034403862⟩,⟨false,1039046400⟩⟩,
        ⟨⟨true,105320869⟩,⟨true,104762357⟩⟩, ⟨⟨false,10755671⟩,⟨false,10822526⟩⟩,
        ⟨⟨true,1123750⟩,⟨true,1115387⟩⟩, ⟨⟨false,116489⟩,⟨false,117959⟩⟩,
        ⟨⟨true,12691⟩,⟨true,12005⟩⟩, ⟨⟨false,1079⟩,⟨false,1678⟩⟩, ⟨⟨true,445⟩,⟨false,139⟩⟩,
        ⟨⟨true,189⟩,⟨false,391⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13404393451611⟩,⟨false,13417412844892⟩⟩, [
        ⟨⟨false,13350874018428⟩,⟨false,13363915700535⟩⟩,
        ⟨⟨true,1135490124812⟩,⟨true,1133250975799⟩⟩,
        ⟨⟨false,106608144754⟩,⟨false,106908506359⟩⟩,
        ⟨⟨true,10365685376⟩,⟨true,10327839325⟩⟩, ⟨⟨false,1029251403⟩,⟨false,1033878355⟩⟩,
        ⟨⟨true,104747326⟩,⟨true,104190908⟩⟩, ⟨⟨false,10698288⟩,⟨false,10764908⟩⟩,
        ⟨⟨true,1117536⟩,⟨true,1109165⟩⟩, ⟨⟨false,115817⟩,⟨false,117337⟩⟩,
        ⟨⟨true,12634⟩,⟨true,11907⟩⟩, ⟨⟨false,1058⟩,⟨false,1698⟩⟩, ⟨⟨true,460⟩,⟨false,171⟩⟩], [
        ⟨⟨false,13404393451611⟩,⟨false,13417412844892⟩⟩,
        ⟨⟨true,1140677877564⟩,⟨true,1138436134129⟩⟩,
        ⟨⟨false,107124913593⟩,⟨false,107425988045⟩⟩,
        ⟨⟨true,10418117996⟩,⟨true,10380154413⟩⟩, ⟨⟨false,1034623414⟩,⟨false,1039267071⟩⟩,
        ⟨⟨true,105306654⟩,⟨true,104748007⟩⟩, ⟨⟨false,10756574⟩,⟨false,10823485⟩⟩,
        ⟨⟨true,1123713⟩,⟨true,1115302⟩⟩, ⟨⟨false,116473⟩,⟨false,117991⟩⟩,
        ⟨⟨true,12707⟩,⟨true,11973⟩⟩, ⟨⟨false,1063⟩,⟨false,1710⟩⟩, ⟨⟨true,461⟩,⟨false,171⟩⟩,
        ⟨⟨true,205⟩,⟨false,423⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13411873723010⟩,⟨false,13424900516402⟩⟩, [
        ⟨⟨false,13358331158080⟩,⟨false,13371380261387⟩⟩,
        ⟨⟨true,1134904599989⟩,⟨true,1132664378938⟩⟩,
        ⟨⟨false,106654252175⟩,⟨false,106954739130⟩⟩,
        ⟨⟨true,10362044102⟩,⟨true,10324184764⟩⟩, ⟨⟨false,1029539793⟩,⟨false,1034168089⟩⟩,
        ⟨⟨true,104724439⟩,⟨true,104167851⟩⟩, ⟨⟨false,10700087⟩,⟨false,10766769⟩⟩,
        ⟨⟨true,1117414⟩,⟨true,1108993⟩⟩, ⟨⟨false,115803⟩,⟨false,117371⟩⟩,
        ⟨⟨true,12650⟩,⟨true,11875⟩⟩, ⟨⟨false,1042⟩,⟨false,1730⟩⟩, ⟨⟨true,476⟩,⟨false,203⟩⟩], [
        ⟨⟨false,13411873723010⟩,⟨false,13424900516402⟩⟩,
        ⟨⟨true,1140090525883⟩,⟨true,1137847710472⟩⟩,
        ⟨⟨false,107171165712⟩,⟨false,107472365644⟩⟩,
        ⟨⟨true,10414465230⟩,⟨true,10376488340⟩⟩, ⟨⟨false,1034912722⟩,⟨false,1039557723⟩⟩,
        ⟨⟨true,105283695⟩,⟨true,104724875⟩⟩, ⟨⟨false,10758381⟩,⟨false,10825351⟩⟩,
        ⟨⟨true,1123590⟩,⟨true,1115130⟩⟩, ⟨⟨false,116459⟩,⟨false,118025⟩⟩,
        ⟨⟨true,12723⟩,⟨true,11941⟩⟩, ⟨⟨false,1047⟩,⟨false,1742⟩⟩, ⟨⟨true,477⟩,⟨false,203⟩⟩,
        ⟨⟨true,221⟩,⟨false,455⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13416155237950⟩,⟨false,13429187038910⟩⟩, [
        ⟨⟨false,13362593980126⟩,⟨false,13375648100812⟩⟩,
        ⟨⟨true,1134506561445⟩,⟨true,1132265574545⟩⟩,
        ⟨⟨false,106691495756⟩,⟨false,106992082923⟩⟩,
        ⟨⟨true,10358552150⟩,⟨true,10320680506⟩⟩, ⟨⟨false,1029867871⟩,⟨false,1034497617⟩⟩,
        ⟨⟨true,104693571⟩,⟨true,104136777⟩⟩, ⟨⟨false,10702977⟩,⟨false,10769725⟩⟩,
        ⟨⟨true,1117161⟩,⟨true,1108692⟩⟩, ⟨⟨false,115806⟩,⟨false,117422⟩⟩,
        ⟨⟨true,12666⟩,⟨true,11843⟩⟩, ⟨⟨false,1026⟩,⟨false,1762⟩⟩, ⟨⟨true,492⟩,⟨false,235⟩⟩], [
        ⟨⟨false,13416155237950⟩,⟨false,13429187038910⟩⟩,
        ⟨⟨true,1139690734635⟩,⟨true,1137447152930⟩⟩,
        ⟨⟨false,107208573974⟩,⟨false,107509874290⟩⟩,
        ⟨⟨true,10410957773⟩,⟨true,10372968547⟩⟩, ⟨⟨false,1035242262⟩,⟨false,1039888721⟩⟩,
        ⟨⟨true,105252690⟩,⟨true,104693665⟩⟩, ⟨⟨false,10761285⟩,⟨false,10828320⟩⟩,
        ⟨⟨true,1123337⟩,⟨true,1114827⟩⟩, ⟨⟨false,116462⟩,⟨false,118076⟩⟩,
        ⟨⟨true,12739⟩,⟨true,11909⟩⟩, ⟨⟨false,1031⟩,⟨false,1774⟩⟩, ⟨⟨true,493⟩,⟨false,235⟩⟩,
        ⟨⟨true,237⟩,⟨false,487⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13418585721685⟩,⟨false,13431620814258⟩⟩, [
        ⟨⟨false,13365010208088⟩,⟨false,13378067623100⟩⟩,
        ⟨⟨true,1134244874931⟩,⟨true,1132003352338⟩⟩,
        ⟨⟨false,106719881435⟩,⟨false,107020546500⟩⟩,
        ⟨⟨true,10355468342⟩,⟨true,10317585948⟩⟩, ⟨⟨false,1030203400⟩,⟨false,1034834601⟩⟩,
        ⟨⟨true,104657025⟩,⟨true,104100005⟩⟩, ⟨⟨false,10706944⟩,⟨false,10773763⟩⟩,
        ⟨⟨true,1116750⟩,⟨true,1108228⟩⟩, ⟨⟨false,115830⟩,⟨false,117494⟩⟩,
        ⟨⟨true,12682⟩,⟨true,11811⟩⟩, ⟨⟨false,1010⟩,⟨false,1794⟩⟩, ⟨⟨true,508⟩,⟨false,267⟩⟩], [
        ⟨⟨false,13418585721685⟩,⟨false,13431620814258⟩⟩,
        ⟨⟨true,1139427499340⟩,⟨true,1137183381141⟩⟩,
        ⟨⟨false,107237128183⟩,⟨false,107538506600⟩⟩,
        ⟨⟨true,10407855603⟩,⟨true,10369855586⟩⟩, ⟨⟨false,1035579800⟩,⟨false,1040227716⟩⟩,
        ⟨⟨true,105215925⟩,⟨true,104656670⟩⟩, ⟨⟨false,10765277⟩,⟨false,10832380⟩⟩,
        ⟨⟨true,1122921⟩,⟨true,1114363⟩⟩, ⟨⟨false,116486⟩,⟨false,118148⟩⟩,
        ⟨⟨true,12755⟩,⟨true,11877⟩⟩, ⟨⟨false,1015⟩,⟨false,1806⟩⟩, ⟨⟨true,509⟩,⟨false,267⟩⟩,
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
        (hz : (⟨⟨false,952255606199⟩,⟨false,962072674304⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,952255606199⟩,⟨false,962072674304⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z104B1
