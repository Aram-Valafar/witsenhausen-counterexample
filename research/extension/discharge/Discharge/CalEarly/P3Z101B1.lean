import Discharge.CalEarly.P3Z101D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z101B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z101D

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

private def midA : Iv := ⟨⟨false,22748099856789⟩,⟨false,22750139653547⟩⟩
private def halfA : Iv := ⟨⟨false,4017057834139⟩,⟨false,4017121269474⟩⟩
private def midB : Iv := ⟨⟨false,30768606459672⟩,⟨false,30769658075718⟩⟩
private def halfB : Iv := ⟨⟨false,4002397152698⟩,⟨false,4003448768744⟩⟩
private def midDiff : Iv := ⟨⟨true,8020506602885⟩,⟨true,8019518422168⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4142341401823⟩,⟨true,4142282656421⟩⟩,
    ⟨⟨false,132076750195⟩,⟨false,132077680823⟩⟩, ⟨⟨false,1182565124⟩,⟨false,1182656073⟩⟩,
    ⟨⟨true,13610480⟩,⟨true,13610346⟩⟩, ⟨⟨true,1050537⟩,⟨true,1050444⟩⟩,
    ⟨⟨false,10870⟩,⟨false,10875⟩⟩, ⟨⟨false,1369⟩,⟨false,1373⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4142285617182⟩,⟨false,4142338476768⟩⟩,
    ⟨⟨false,126963110458⟩,⟨false,126999147216⟩⟩, ⟨⟨false,1366342747⟩,⟨false,1367017220⟩⟩,
    ⟨⟨true,10813112⟩,⟨true,10800111⟩⟩, ⟨⟨true,1144882⟩,⟨true,1143580⟩⟩,
    ⟨⟨false,3680⟩,⟨false,3704⟩⟩, ⟨⟨false,1630⟩,⟨false,1639⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1857264316551⟩,⟨false,1857877345270⟩⟩, [
        ⟨⟨false,1845590617686⟩,⟨false,1846210310457⟩⟩,
        ⟨⟨true,207184626056⟩,⟨true,207009280610⟩⟩,
        ⟨⟨false,23250952566⟩,⟨false,23282769616⟩⟩, ⟨⟨true,2620038110⟩,⟨true,2615069443⟩⟩,
        ⟨⟨false,294517675⟩,⟨false,295236891⟩⟩, ⟨⟨true,33313260⟩,⟨true,33213779⟩⟩,
        ⟨⟨false,3750551⟩,⟨false,3763926⟩⟩, ⟨⟨true,425839⟩,⟨true,424055⟩⟩,
        ⟨⟨false,47995⟩,⟨false,48253⟩⟩, ⟨⟨true,5494⟩,⟨true,5421⟩⟩,
        ⟨⟨false,594⟩,⟨false,648⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1857264316551⟩,⟨false,1857877345270⟩⟩,
        ⟨⟨true,208497543717⟩,⟨true,208322249324⟩⟩,
        ⟨⟨false,23398824579⟩,⟨false,23430716025⟩⟩, ⟨⟨true,2636731886⟩,⟨true,2631745625⟩⟩,
        ⟨⟨false,296400799⟩,⟨false,297123057⟩⟩, ⟨⟨true,33526650⟩,⟨true,33426704⟩⟩,
        ⟨⟨false,3774659⟩,⟨false,3788096⟩⟩, ⟨⟨true,428583⟩,⟨true,426784⟩⟩,
        ⟨⟨false,48303⟩,⟨false,48562⟩⟩, ⟨⟨true,5529⟩,⟨true,5455⟩⟩,
        ⟨⟨false,596⟩,⟨false,652⟩⟩, ⟨⟨true,96⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3206829467505⟩,⟨false,3207836546477⟩⟩, [
        ⟨⟨false,3188719015099⟩,⟨false,3189737498549⟩⟩,
        ⟨⟨true,338443857318⟩,⟨true,338152613028⟩⟩,
        ⟨⟨false,36079258474⟩,⟨false,36130109999⟩⟩, ⟨⟨true,3879799686⟩,⟨true,3872194628⟩⟩,
        ⟨⟨false,417931543⟩,⟨false,418986963⟩⟩, ⟨⟨true,45491196⟩,⟨true,45350850⟩⟩,
        ⟨⟨false,4946221⟩,⟨false,4964433⟩⟩, ⟨⟨true,544403⟩,⟨true,542032⟩⟩,
        ⟨⟨false,59637⟩,⟨false,60000⟩⟩, ⟨⟨true,6680⟩,⟨true,6554⟩⟩,
        ⟨⟨false,683⟩,⟨false,788⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3206829467505⟩,⟨false,3207836546477⟩⟩,
        ⟨⟨true,340387480012⟩,⟨true,340096363823⟩⟩,
        ⟨⟨false,36289055786⟩,⟨false,36340012993⟩⟩, ⟨⟨true,3902590500⟩,⟨true,3894960877⟩⟩,
        ⟨⟨false,420414634⟩,⟨false,421474176⟩⟩, ⟨⟨true,45763937⟩,⟨true,45622982⟩⟩,
        ⟨⟨false,4976180⟩,⟨false,4994474⟩⟩, ⟨⟨true,547726⟩,⟨true,545339⟩⟩,
        ⟨⟨false,60002⟩,⟨false,60367⟩⟩, ⟨⟨true,6721⟩,⟨true,6591⟩⟩,
        ⟨⟨false,686⟩,⟨false,792⟩⟩, ⟨⟨true,132⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4179337773787⟩,⟨false,4180591814129⟩⟩, [
        ⟨⟨false,4157866626593⟩,⟨false,4159135252939⟩⟩,
        ⟨⟨true,419003943076⟩,⟨true,418636422391⟩⟩,
        ⟨⟨false,42780189653⟩,⟨false,42842132532⟩⟩, ⟨⟨true,4440444056⟩,⟨true,4431507415⟩⟩,
        ⟨⟨false,464731895⟩,⟨false,465933570⟩⟩, ⟨⟨true,49431997⟩,⟨true,49276359⟩⟩,
        ⟨⟨false,5276253⟩,⟨false,5296038⟩⟩, ⟨⟨true,572385⟩,⟨true,569829⟩⟩,
        ⟨⟨false,61963⟩,⟨false,62387⟩⟩, ⟨⟨true,6906⟩,⟨true,6729⟩⟩,
        ⟨⟨false,676⟩,⟨false,829⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4179337773787⟩,⟨false,4180591814129⟩⟩,
        ⟨⟨true,421228016420⟩,⟨true,420860685250⟩⟩,
        ⟨⟨false,43013458904⟩,⟨false,43075519821⟩⟩, ⟨⟨true,4465206207⟩,⟨true,4456242459⟩⟩,
        ⟨⟨false,467380514⟩,⟨false,468586661⟩⟩, ⟨⟨true,49718727⟩,⟨true,49562439⟩⟩,
        ⟨⟨false,5307391⟩,⟨false,5327261⟩⟩, ⟨⟨true,575810⟩,⟨true,573234⟩⟩,
        ⟨⟨false,62336⟩,⟨false,62763⟩⟩, ⟨⟨true,6947⟩,⟨true,6768⟩⟩,
        ⟨⟨false,679⟩,⟨false,834⟩⟩, ⟨⟨true,164⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4874317453566⟩,⟨false,4875721574312⟩⟩, [
        ⟨⟨false,4851214558540⟩,⟨false,4852635272975⟩⟩,
        ⟨⟨true,466466473942⟩,⟨true,466048836059⟩⟩,
        ⟨⟨false,46034666897⟩,⟨false,46102858949⟩⟩, ⟨⟨true,4665300871⟩,⟨true,4655734351⟩⟩,
        ⟨⟨false,480236976⟩,⟨false,481496419⟩⟩, ⟨⟨true,50512995⟩,⟨true,50352311⟩⟩,
        ⟨⟨false,5351160⟩,⟨false,5371402⟩⟩, ⟨⟨true,577676⟩,⟨true,575041⟩⟩,
        ⟨⟨false,62307⟩,⟨false,62782⟩⟩, ⟨⟨true,6955⟩,⟨true,6730⟩⟩,
        ⟨⟨false,660⟩,⟨false,861⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4874317453566⟩,⟨false,4875721574312⟩⟩,
        ⟨⟨true,468802934140⟩,⟨true,468385523602⟩⟩,
        ⟨⟨false,46275710258⟩,⟨false,46344024874⟩⟩, ⟨⟨true,4690603323⟩,⟨true,4681008876⟩⟩,
        ⟨⟨false,482923163⟩,⟨false,484187169⟩⟩, ⟨⟨true,50802359⟩,⟨true,50641013⟩⟩,
        ⟨⟨false,5382480⟩,⟨false,5402808⟩⟩, ⟨⟨true,581112⟩,⟨true,578460⟩⟩,
        ⟨⟨false,62680⟩,⟨false,63159⟩⟩, ⟨⟨true,6996⟩,⟨true,6769⟩⟩,
        ⟨⟨false,663⟩,⟨false,866⟩⟩, ⟨⟨true,196⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5366844649742⟩,⟨false,5368336441904⟩⟩, [
        ⟨⟨false,5343027635915⟩,⟨false,5344537196025⟩⟩,
        ⟨⟨true,492884303479⟩,⟨true,492433720375⟩⟩,
        ⟨⟨false,47458993577⟩,⟨false,47530540503⟩⟩, ⟨⟨true,4742926526⟩,⟨true,4733089137⟩⟩,
        ⟨⟨false,484462638⟩,⟨false,485741920⟩⟩, ⟨⟨true,50746515⟩,⟨true,50584425⟩⟩,
        ⟨⟨false,5363962⟩,⟨false,5384333⟩⟩, ⟨⟨true,578419⟩,⟨true,575728⟩⟩,
        ⟨⟨false,62322⟩,⟨false,62846⟩⟩, ⟨⟨true,6987⟩,⟨true,6714⟩⟩,
        ⟨⟨false,644⟩,⟨false,893⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5366844649742⟩,⟨false,5368336441904⟩⟩,
        ⟨⟨true,495259528445⟩,⟨true,494809191516⟩⟩,
        ⟨⟨false,47702155580⟩,⟨false,47773826578⟩⟩, ⟨⟨true,4768345585⟩,⟨true,4758480048⟩⟩,
        ⟨⟨false,487155254⟩,⟨false,488439117⟩⟩, ⟨⟨true,51036236⟩,⟨true,50873484⟩⟩,
        ⟨⟨false,5395303⟩,⟨false,5415758⟩⟩, ⟨⟨true,581855⟩,⟨true,579148⟩⟩,
        ⟨⟨false,62695⟩,⟨false,63223⟩⟩, ⟨⟨true,7028⟩,⟨true,6753⟩⟩,
        ⟨⟨false,647⟩,⟨false,898⟩⟩, ⟨⟨true,228⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5712997289168⟩,⟨false,5714537578775⟩⟩, [
        ⟨⟨false,5688915346486⟩,⟨false,5690474020605⟩⟩,
        ⟨⟨true,506342183627⟩,⟨true,505869871909⟩⟩,
        ⟨⟨false,47987189327⟩,⟨false,48060403762⟩⟩, ⟨⟨true,4764027684⟩,⟨true,4754090264⟩⟩,
        ⟨⟨false,485306578⟩,⟨false,486591322⟩⟩, ⟨⟨true,50781063⟩,⟨true,50618664⟩⟩,
        ⟨⟨false,5365341⟩,⟨false,5385773⟩⟩, ⟨⟨true,578503⟩,⟨true,575763⟩⟩,
        ⟨⟨false,62306⟩,⟨false,62878⟩⟩, ⟨⟨true,7019⟩,⟨true,6698⟩⟩,
        ⟨⟨false,628⟩,⟨false,925⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5712997289168⟩,⟨false,5714537578775⟩⟩,
        ⟨⟨true,508727934843⟩,⟨true,508255876497⟩⟩,
        ⟨⟨false,48230774623⟩,⟨false,48304113563⟩⟩, ⟨⟨true,4789463967⟩,⟨true,4779498354⟩⟩,
        ⟨⟨false,487999899⟩,⟨false,489289227⟩⟩, ⟨⟨true,51070816⟩,⟨true,50907752⟩⟩,
        ⟨⟨false,5396683⟩,⟨false,5417199⟩⟩, ⟨⟨true,581939⟩,⟨true,579183⟩⟩,
        ⟨⟨false,62679⟩,⟨false,63255⟩⟩, ⟨⟨true,7060⟩,⟨true,6737⟩⟩,
        ⟨⟨false,631⟩,⟨false,930⟩⟩, ⟨⟨true,260⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5954256775940⟩,⟨false,5955821734907⟩⟩, [
        ⟨⟨false,5930102995051⟩,⟨false,5931686605094⟩⟩,
        ⟨⟨true,512138823533⟩,⟨true,511652092043⟩⟩,
        ⟨⟨false,48130218088⟩,⟨false,48204147100⟩⟩, ⟨⟨true,4767693150⟩,⟨true,4757728012⟩⟩,
        ⟨⟨false,485401338⟩,⟨false,486687097⟩⟩, ⟨⟨true,50783636⟩,⟨true,50621163⟩⟩,
        ⟨⟨false,5365384⟩,⟨false,5385865⟩⟩, ⟨⟨true,578535⟩,⟨true,575747⟩⟩,
        ⟨⟨false,62290⟩,⟨false,62910⟩⟩, ⟨⟨true,7051⟩,⟨true,6682⟩⟩,
        ⟨⟨false,612⟩,⟨false,957⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5954256775940⟩,⟨false,5955821734907⟩⟩,
        ⟨⟨true,514526400023⟩,⟨true,514039923584⟩⟩,
        ⟨⟨false,48373850983⟩,⟨false,48447904586⟩⟩, ⟨⟨true,4793130704⟩,⟨true,4783137367⟩⟩,
        ⟨⟨false,488094691⟩,⟨false,489385036⟩⟩, ⟨⟨true,51073390⟩,⟨true,50910252⟩⟩,
        ⟨⟨false,5396726⟩,⟨false,5417291⟩⟩, ⟨⟨true,581971⟩,⟨true,579167⟩⟩,
        ⟨⟨false,62663⟩,⟨false,63287⟩⟩, ⟨⟨true,7092⟩,⟨true,6721⟩⟩,
        ⟨⟨false,615⟩,⟨false,962⟩⟩, ⟨⟨true,292⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6121012393055⟩,⟨false,6122588099043⟩⟩, [
        ⟨⟨false,6096850188879⟩,⟨false,6098444609390⟩⟩,
        ⟨⟨true,513654918639⟩,⟨true,513158533658⟩⟩,
        ⟨⟨false,48146900771⟩,⟨false,48221029388⟩⟩, ⟨⟨true,4767901262⟩,⟨true,4757932472⟩⟩,
        ⟨⟨false,485403975⟩,⟨false,486689833⟩⟩, ⟨⟨true,50783700⟩,⟨true,50621178⟩⟩,
        ⟨⟨false,5365368⟩,⟨false,5385897⟩⟩, ⟨⟨true,578567⟩,⟨true,575731⟩⟩,
        ⟨⟨false,62274⟩,⟨false,62942⟩⟩, ⟨⟨true,7083⟩,⟨true,6666⟩⟩,
        ⟨⟨false,596⟩,⟨false,989⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6121012393055⟩,⟨false,6122588099043⟩⟩,
        ⟨⟨true,516042598257⟩,⟨true,515546468364⟩⟩,
        ⟨⟨false,48390535005⟩,⟨false,48464788222⟩⟩, ⟨⟨true,4793338836⟩,⟨true,4783341847⟩⟩,
        ⟨⟨false,488097328⟩,⟨false,489387773⟩⟩, ⟨⟨true,51073454⟩,⟨true,50910267⟩⟩,
        ⟨⟨false,5396710⟩,⟨false,5417323⟩⟩, ⟨⟨true,582003⟩,⟨true,579151⟩⟩,
        ⟨⟨false,62647⟩,⟨false,63319⟩⟩, ⟨⟨true,7124⟩,⟨true,6705⟩⟩,
        ⟨⟨false,599⟩,⟨false,994⟩⟩, ⟨⟨true,324⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6235312791931⟩,⟨false,6236895821640⟩⟩, [
        ⟨⟨false,6211147485719⟩,⟨false,6212749261290⟩⟩,
        ⟨⟨true,512978740996⟩,⟨true,512475812130⟩⟩,
        ⟨⟨false,48153029869⟩,⟨false,48227245453⟩⟩, ⟨⟨true,4767838615⟩,⟨true,4757868517⟩⟩,
        ⟨⟨false,485404643⟩,⟨false,486690564⟩⟩, ⟨⟨true,50783713⟩,⟨true,50621143⟩⟩,
        ⟨⟨false,5365352⟩,⟨false,5385929⟩⟩, ⟨⟨true,578584⟩,⟨true,575700⟩⟩,
        ⟨⟨false,62258⟩,⟨false,62974⟩⟩, ⟨⟨true,7100⟩,⟨true,6635⟩⟩,
        ⟨⟨false,580⟩,⟨false,1021⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6235312791931⟩,⟨false,6236895821640⟩⟩,
        ⟨⟨true,515366388816⟩,⟨true,514863715336⟩⟩,
        ⟨⟨false,48396664450⟩,⟨false,48471004639⟩⟩, ⟨⟨true,4793276184⟩,⟨true,4783277888⟩⟩,
        ⟨⟨false,488097996⟩,⟨false,489388504⟩⟩, ⟨⟨true,51073467⟩,⟨true,50910232⟩⟩,
        ⟨⟨false,5396694⟩,⟨false,5417355⟩⟩, ⟨⟨true,582020⟩,⟨true,579120⟩⟩,
        ⟨⟨false,62631⟩,⟨false,63351⟩⟩, ⟨⟨true,7141⟩,⟨true,6674⟩⟩,
        ⟨⟨false,583⟩,⟨false,1026⟩⟩, ⟨⟨true,341⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6313006365753⟩,⟨false,6314597654214⟩⟩, [
        ⟨⟨false,6288823123552⟩,⟨false,6290433244417⟩⟩,
        ⟨⟨true,511348253022⟩,⟨true,510840826936⟩⟩,
        ⟨⟨false,48188720471⟩,⟨false,48263116146⟩⟩, ⟨⟨true,4767027323⟩,⟨true,4757050970⟩⟩,
        ⟨⟨false,485423692⟩,⟨false,486709837⟩⟩, ⟨⟨true,50783275⟩,⟨true,50620653⟩⟩,
        ⟨⟨false,5365342⟩,⟨false,5385967⟩⟩, ⟨⟨true,578600⟩,⟨true,575668⟩⟩,
        ⟨⟨false,62242⟩,⟨false,63006⟩⟩, ⟨⟨true,7116⟩,⟨true,6603⟩⟩,
        ⟨⟨false,564⟩,⟨false,1053⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6313006365753⟩,⟨false,6314597654214⟩⟩,
        ⟨⟨true,513735493009⟩,⟨true,513228323447⟩⟩,
        ⟨⟨false,48432364637⟩,⟨false,48506884910⟩⟩, ⟨⟨true,4792464661⟩,⟨true,4782460109⟩⟩,
        ⟨⟨false,488117052⟩,⟨false,489407784⟩⟩, ⟨⟨true,51073029⟩,⟨true,50909742⟩⟩,
        ⟨⟨false,5396684⟩,⟨false,5417393⟩⟩, ⟨⟨true,582036⟩,⟨true,579088⟩⟩,
        ⟨⟨false,62615⟩,⟨false,63383⟩⟩, ⟨⟨true,7157⟩,⟨true,6642⟩⟩,
        ⟨⟨false,567⟩,⟨false,1058⟩⟩, ⟨⟨true,357⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6365378673633⟩,⟨false,6366977756987⟩⟩, [
        ⟨⟨false,6341160653402⟩,⟨false,6342778669489⟩⟩,
        ⟨⟨true,509457164972⟩,⟨true,508946613368⟩⟩,
        ⟨⟨false,48258044358⟩,⟨false,48332655027⟩⟩, ⟨⟨true,4764450094⟩,⟨true,4754462016⟩⟩,
        ⟨⟨false,485520780⟩,⟨false,486807554⟩⟩, ⟨⟨true,50779593⟩,⟨true,50616896⟩⟩,
        ⟨⟨false,5365461⟩,⟨false,5386136⟩⟩, ⟨⟨true,578616⟩,⟨true,575636⟩⟩,
        ⟨⟨false,62226⟩,⟨false,63038⟩⟩, ⟨⟨true,7132⟩,⟨true,6571⟩⟩,
        ⟨⟨false,548⟩,⟨false,1085⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6365378673633⟩,⟨false,6366977756987⟩⟩,
        ⟨⟨true,511843112029⟩,⟨true,511332818791⟩⟩,
        ⟨⟨false,48501737250⟩,⟨false,48576472502⟩⟩, ⟨⟨true,4789885572⟩,⟨true,4779869292⟩⟩,
        ⟨⟨false,488214210⟩,⟨false,489505572⟩⟩, ⟨⟨true,51069343⟩,⟨true,50905982⟩⟩,
        ⟨⟨false,5396804⟩,⟨false,5417562⟩⟩, ⟨⟨true,582052⟩,⟨true,579056⟩⟩,
        ⟨⟨false,62599⟩,⟨false,63415⟩⟩, ⟨⟨true,7173⟩,⟨true,6610⟩⟩,
        ⟨⟨false,551⟩,⟨false,1090⟩⟩, ⟨⟨true,373⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6400389114944⟩,⟨false,6401994909281⟩⟩, [
        ⟨⟨false,6376124551327⟩,⟨false,6377749370980⟩⟩,
        ⟨⟨true,507662119499⟩,⟨true,507149374478⟩⟩,
        ⟨⟨false,48350869056⟩,⟨false,48425691608⟩⟩, ⟨⟨true,4759615340⟩,⟨true,4749611378⟩⟩,
        ⟨⟨false,485774354⟩,⟨false,487062258⟩⟩, ⟨⟨true,50766223⟩,⟨true,50603408⟩⟩,
        ⟨⟨false,5366149⟩,⟨false,5386878⟩⟩, ⟨⟨true,578601⟩,⟨true,575573⟩⟩,
        ⟨⟨false,62210⟩,⟨false,63070⟩⟩, ⟨⟨true,7148⟩,⟨true,6539⟩⟩,
        ⟨⟨false,532⟩,⟨false,1117⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6400389114944⟩,⟨false,6401994909281⟩⟩,
        ⟨⟨true,510045642460⟩,⟨true,509533157948⟩⟩,
        ⟨⟨false,48594689104⟩,⟨false,48669636244⟩⟩, ⟨⟨true,4785044104⟩,⟨true,4775011931⟩⟩,
        ⟨⟨false,488468140⟩,⟨false,489760632⟩⟩, ⟨⟨true,51055953⟩,⟨true,50892474⟩⟩,
        ⟨⟨false,5397492⟩,⟨false,5418305⟩⟩, ⟨⟨true,582037⟩,⟨true,578993⟩⟩,
        ⟨⟨false,62583⟩,⟨false,63447⟩⟩, ⟨⟨true,7189⟩,⟨true,6578⟩⟩,
        ⟨⟨false,535⟩,⟨false,1122⟩⟩, ⟨⟨true,389⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6423598985407⟩,⟨false,6425210230502⟩⟩, [
        ⟨⟨false,6399282677221⟩,⟨false,6400913023484⟩⟩,
        ⟨⟨true,506119497577⟩,⟨true,505605201846⟩⟩,
        ⟨⟨false,48454070150⟩,⟨false,48529082570⟩⟩, ⟨⟨true,4752681183⟩,⟨true,4742658911⟩⟩,
        ⟨⟨false,486242253⟩,⟨false,487531791⟩⟩, ⟨⟨true,50734538⟩,⟨true,50571544⟩⟩,
        ⟨⟨false,5368284⟩,⟨false,5389069⟩⟩, ⟨⟨true,578479⟩,⟨true,575402⟩⟩,
        ⟨⟨false,62196⟩,⟨false,63104⟩⟩, ⟨⟨true,7164⟩,⟨true,6507⟩⟩,
        ⟨⟨false,516⟩,⟨false,1149⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6423598985407⟩,⟨false,6425210230502⟩⟩,
        ⟨⟨true,508499543879⟩,⟨true,507985510719⟩⟩,
        ⟨⟨false,48698124809⟩,⟨false,48773261856⟩⟩, ⟨⟨true,4778094048⟩,⟨true,4768043552⟩⟩,
        ⟨⟨false,488937119⟩,⟨false,490231249⟩⟩, ⟨⟨true,51024196⟩,⟨true,50860533⟩⟩,
        ⟨⟨false,5399632⟩,⟨false,5420502⟩⟩, ⟨⟨true,581914⟩,⟨true,578822⟩⟩,
        ⟨⟨false,62569⟩,⟨false,63481⟩⟩, ⟨⟨true,7205⟩,⟨true,6546⟩⟩,
        ⟨⟨false,519⟩,⟨false,1154⟩⟩, ⟨⟨true,405⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6438858021695⟩,⟨false,6440473513691⟩⟩, [
        ⟨⟨false,6414490346293⟩,⟨false,6416124996729⟩⟩,
        ⟨⟨true,504873241531⟩,⟨true,504357833424⟩⟩,
        ⟨⟨false,48556491956⟩,⟨false,48631665305⟩⟩, ⟨⟨true,4744239380⟩,⟨true,4734198231⟩⟩,
        ⟨⟨false,486940042⟩,⟨false,488231613⟩⟩, ⟨⟨true,50676718⟩,⟨true,50513472⟩⟩,
        ⟨⟨false,5373070⟩,⟨false,5393923⟩⟩, ⟨⟨true,578102⟩,⟨true,574976⟩⟩,
        ⟨⟨false,62206⟩,⟨false,63162⟩⟩, ⟨⟨true,7180⟩,⟨true,6475⟩⟩,
        ⟨⟨false,500⟩,⟨false,1181⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6438858021695⟩,⟨false,6440473513691⟩⟩,
        ⟨⟨true,507249053991⟩,⟨true,506733910399⟩⟩,
        ⟨⟨false,48800896579⟩,⟨false,48876194639⟩⟩, ⟨⟨true,4769623231⟩,⟨true,4759553835⟩⟩,
        ⟨⟨false,489637318⟩,⟨false,490933489⟩⟩, ⟨⟨true,50966174⟩,⟨true,50802258⟩⟩,
        ⟨⟨false,5404433⟩,⟨false,5425372⟩⟩, ⟨⟨true,581536⟩,⟨true,578395⟩⟩,
        ⟨⟨false,62579⟩,⟨false,63539⟩⟩, ⟨⟨true,7221⟩,⟨true,6514⟩⟩,
        ⟨⟨false,503⟩,⟨false,1186⟩⟩, ⟨⟨true,421⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6448806593796⟩,⟨false,6450425290298⟩⟩, [
        ⟨⟨false,6424391739753⟩,⟨false,6426029635198⟩⟩,
        ⟨⟨true,503909353005⟩,⟨true,503393134217⟩⟩,
        ⟨⟨false,48650517304⟩,⟨false,48725822125⟩⟩, ⟨⟨true,4735048481⟩,⟨true,4724989239⟩⟩,
        ⟨⟨false,487840303⟩,⟨false,489134159⟩⟩, ⟨⟨true,50588376⟩,⟨true,50424813⟩⟩,
        ⟨⟨false,5381738⟩,⟨false,5402668⟩⟩, ⟨⟨true,577270⟩,⟨true,574093⟩⟩,
        ⟨⟨false,62267⟩,⟨false,63271⟩⟩, ⟨⟨true,7196⟩,⟨true,6443⟩⟩,
        ⟨⟨false,484⟩,⟨false,1213⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6448806593796⟩,⟨false,6450425290298⟩⟩,
        ⟨⟨true,506280553691⟩,⟨true,505764600862⟩⟩,
        ⟨⟨false,48895373656⟩,⟨false,48970803313⟩⟩, ⟨⟨true,4760387992⟩,⟨true,4750300465⟩⟩,
        ⟨⟨false,490541939⟩,⟨false,491840400⟩⟩, ⟨⟨true,50877401⟩,⟨true,50713168⟩⟩,
        ⟨⟨false,5413143⟩,⟨false,5434159⟩⟩, ⟨⟨true,580701⟩,⟨true,577507⟩⟩,
        ⟨⟨false,62640⟩,⟨false,63648⟩⟩, ⟨⟨true,7237⟩,⟨true,6482⟩⟩,
        ⟨⟨false,487⟩,⟨false,1218⟩⟩, ⟨⟨true,437⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6455239002838⟩,⟨false,6456860054934⟩⟩, [
        ⟨⟨false,6430783245321⟩,⟨false,6432423523300⟩⟩,
        ⟨⟨true,503188320549⟩,⟨true,502671513303⟩⟩,
        ⟨⟨false,48731983029⟩,⟨false,48807392328⟩⟩, ⟨⟨true,4725829938⟩,⟨true,4715754269⟩⟩,
        ⟨⟨false,488885070⟩,⟨false,490181330⟩⟩, ⟨⟨true,50469802⟩,⟨true,50305871⟩⟩,
        ⟨⟨false,5395196⟩,⟨false,5416217⟩⟩, ⟨⟨true,575760⟩,⟨true,572527⟩⟩,
        ⟨⟨false,62417⟩,⟨false,63470⟩⟩, ⟨⟨true,7200⟩,⟨true,6399⟩⟩,
        ⟨⟨false,468⟩,⟨false,1245⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6455239002838⟩,⟨false,6456860054934⟩⟩,
        ⟨⟨true,505554892538⟩,⟨true,505038352141⟩⟩,
        ⟨⟨false,48977363972⟩,⟨false,49052898278⟩⟩, ⟨⟨true,4751109901⟩,⟨true,4741005898⟩⟩,
        ⟨⟨false,491593478⟩,⟨false,492894351⟩⟩, ⟨⟨true,50758056⟩,⟨true,50593456⟩⟩,
        ⟨⟨false,5426690⟩,⟨false,5447796⟩⟩, ⟨⟨true,579181⟩,⟨true,575933⟩⟩,
        ⟨⟨false,62794⟩,⟨false,63850⟩⟩, ⟨⟨true,7241⟩,⟨true,6438⟩⟩,
        ⟨⟨false,471⟩,⟨false,1250⟩⟩, ⟨⟨true,453⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5004390587648⟩,⟨false,5010416247807⟩⟩, [
        ⟨⟨false,4975333706175⟩,⟨false,4981364593544⟩⟩,
        ⟨⟨true,537235481195⟩,⟨true,536168612597⟩⟩,
        ⟨⟨false,57858404116⟩,⟨false,58019138043⟩⟩, ⟨⟨true,6274257389⟩,⟨true,6251894019⟩⟩,
        ⟨⟨false,676441437⟩,⟨false,679408939⟩⟩, ⟨⟨true,73666613⟩,⟨true,73284935⟩⟩,
        ⟨⟨false,7949798⟩,⟨false,7997850⟩⟩, ⟨⟨true,869437⟩,⟨true,863454⟩⟩,
        ⟨⟨false,93884⟩,⟨false,94649⟩⟩, ⟨⟨true,10335⟩,⟨true,10202⟩⟩,
        ⟨⟨false,1089⟩,⟨false,1151⟩⟩, ⟨⟨true,150⟩,⟨true,95⟩⟩], [
        ⟨⟨false,5004390587648⟩,⟨false,5010416247807⟩⟩,
        ⟨⟨true,540377186440⟩,⟨true,539308379403⟩⟩,
        ⟨⟨false,58198122654⟩,⟨false,58359340763⟩⟩, ⟨⟨true,6311144990⟩,⟨true,6288699047⟩⟩,
        ⟨⟨false,680434006⟩,⟨false,683413783⟩⟩, ⟨⟨true,74101968⟩,⟨true,73718592⟩⟩,
        ⟨⟨false,7996959⟩,⟨false,8045234⟩⟩, ⟨⟨true,874601⟩,⟨true,868590⟩⟩,
        ⟨⟨false,94445⟩,⟨false,95213⟩⟩, ⟨⟨true,10397⟩,⟨true,10262⟩⟩,
        ⟨⟨false,1095⟩,⟨false,1156⟩⟩, ⟨⟨true,151⟩,⟨true,95⟩⟩, ⟨⟨true,13⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8192034252610⟩,⟨false,8201423644846⟩⟩, [
        ⟨⟨false,8148909066717⟩,⟨false,8158309831273⟩⟩,
        ⟨⟨true,835785506932⟩,⟨true,834149855335⟩⟩,
        ⟨⟨false,85887513222⟩,⟨false,86125873761⟩⟩, ⟨⟨true,8925076673⟩,⟨true,8893088360⟩⟩,
        ⟨⟨false,925757962⟩,⟨false,929855626⟩⟩, ⟨⟨true,97369639⟩,⟨true,96859779⟩⟩,
        ⟨⟨false,10182740⟩,⟨false,10245015⟩⟩, ⟨⟨true,1082849⟩,⟨true,1075288⟩⟩,
        ⟨⟨false,113996⟩,⟨false,114964⟩⟩, ⟨⟨true,12293⟩,⟨true,12095⟩⟩,
        ⟨⟨false,1247⟩,⟨false,1362⟩⟩, ⟨⟨true,194⟩,⟨true,86⟩⟩], [
        ⟨⟨false,8192034252610⟩,⟨false,8201423644846⟩⟩,
        ⟨⟨true,840253462199⟩,⟨true,838615293721⟩⟩,
        ⟨⟨false,86352369945⟩,⟨false,86591380236⟩⟩, ⟨⟨true,8973823486⟩,⟨true,8941726282⟩⟩,
        ⟨⟨false,930871324⟩,⟨false,934984780⟩⟩, ⟨⟨true,97911761⟩,⟨true,97399767⟩⟩,
        ⟨⟨false,10240006⟩,⟨false,10302551⟩⟩, ⟨⟨true,1088981⟩,⟨true,1081386⟩⟩,
        ⟨⟨false,114652⟩,⟨false,115621⟩⟩, ⟨⟨true,12365⟩,⟨true,12163⟩⟩,
        ⟨⟨false,1254⟩,⟨false,1367⟩⟩, ⟨⟨true,195⟩,⟨true,86⟩⟩, ⟨⟨true,29⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10205726611120⟩,⟨false,10216941363618⟩⟩, [
        ⟨⟨false,10156149340083⟩,⟨false,10167380203267⟩⟩,
        ⟨⟨true,996549440361⟩,⟨true,994616199432⟩⟩,
        ⟨⟨false,98747972605⟩,⟨false,99022545687⟩⟩, ⟨⟨true,9962235340⟩,⟨true,9926325035⟩⟩,
        ⟨⟨false,1008971500⟩,⟨false,1013468186⟩⟩, ⟨⟨true,104126348⟩,⟨true,103577405⟩⟩,
        ⟨⟨false,10726277⟩,⟨false,10792310⟩⟩, ⟨⟨true,1127294⟩,⟨true,1119353⟩⟩,
        ⟨⟨false,117554⟩,⟨false,118601⟩⟩, ⟨⟨true,12612⟩,⟨true,12362⟩⟩,
        ⟨⟨false,1246⟩,⟨false,1411⟩⟩, ⟨⟨true,226⟩,⟨true,70⟩⟩], [
        ⟨⟨false,10205726611120⟩,⟨false,10216941363618⟩⟩,
        ⟨⟨true,1001535900214⟩,⟨true,999600015440⟩⟩,
        ⟨⟨false,99254578070⟩,⟨false,99529852778⟩⟩, ⟨⟨true,10014360067⟩,⟨true,9978333263⟩⟩,
        ⟨⟨false,1014357571⟩,⟨false,1018870946⟩⟩, ⟨⟨true,104690681⟩,⟨true,104139510⟩⟩,
        ⟨⟨false,10785342⟩,⟨false,10851652⟩⟩, ⟨⟨true,1133574⟩,⟨true,1125597⟩⟩,
        ⟨⟨false,118223⟩,⟨false,119270⟩⟩, ⟨⟨true,12684⟩,⟨true,12430⟩⟩,
        ⟨⟨false,1253⟩,⟨false,1416⟩⟩, ⟨⟨true,227⟩,⟨true,70⟩⟩, ⟨⟨true,45⟩,⟨false,104⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11467325395986⟩,⟨false,11479496156013⟩⟩, [
        ⟨⟨false,11414994737185⟩,⟨false,11427184647609⟩⟩,
        ⟨⟨true,1079677292075⟩,⟨true,1077590791368⟩⟩,
        ⟨⟨false,104237498914⟩,⟨false,104528312873⟩⟩,
        ⟨⟨true,10328236665⟩,⟨true,10290833121⟩⟩, ⟨⟨false,1033261165⟩,⟨false,1037885681⟩⟩,
        ⟨⟨true,105761022⟩,⟨true,105201567⟩⟩, ⟨⟨false,10835226⟩,⟨false,10902131⟩⟩,
        ⟨⟨true,1134714⟩,⟨true,1126667⟩⟩, ⟨⟨false,118024⟩,⟨false,119126⟩⟩,
        ⟨⟨true,12670⟩,⟨true,12370⟩⟩, ⟨⟨false,1230⟩,⟨false,1443⟩⟩, ⟨⟨true,258⟩,⟨true,54⟩⟩], [
        ⟨⟨false,11467325395986⟩,⟨false,11479496156013⟩⟩,
        ⟨⟨true,1084846586021⟩,⟨true,1082757435017⟩⟩,
        ⟨⟨false,104756287505⟩,⟨false,105047817715⟩⟩,
        ⟨⟨true,10381177995⟩,⟨true,10343656004⟩⟩, ⟨⟨false,1038701891⟩,⟨false,1043343294⟩⟩,
        ⟨⟨true,106329053⟩,⟨true,105767349⟩⟩, ⟨⟨false,10894540⟩,⟨false,10961721⟩⟩,
        ⟨⟨true,1141012⟩,⟨true,1132928⟩⟩, ⟨⟨false,118693⟩,⟨false,119797⟩⟩,
        ⟨⟨true,12742⟩,⟨true,12438⟩⟩, ⟨⟨false,1237⟩,⟨false,1448⟩⟩, ⟨⟨true,259⟩,⟨true,54⟩⟩,
        ⟨⟨true,61⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12251213702951⟩,⟨false,12263861962301⟩⟩, [
        ⟨⟨false,12197822938614⟩,⟨false,12210492034003⟩⟩,
        ⟨⟨true,1120308201796⟩,⟨true,1118143893332⟩⟩,
        ⟨⟨false,106351109313⟩,⟨false,106648824577⟩⟩,
        ⟨⟨true,10439564075⟩,⟨true,10401645000⟩⟩, ⟨⟨false,1039103823⟩,⟨false,1043763893⟩⟩,
        ⟨⟨true,106073114⟩,⟨true,105511287⟩⟩, ⟨⟨false,10851714⟩,⟨false,10918804⟩⟩,
        ⟨⟨true,1135631⟩,⟨true,1127527⟩⟩, ⟨⟨false,118047⟩,⟨false,119197⟩⟩,
        ⟨⟨true,12702⟩,⟨true,12354⟩⟩, ⟨⟨false,1214⟩,⟨false,1475⟩⟩, ⟨⟨true,290⟩,⟨true,38⟩⟩], [
        ⟨⟨false,12251213702951⟩,⟨false,12263861962301⟩⟩,
        ⟨⟨true,1125533063874⟩,⟨true,1123366116022⟩⟩,
        ⟨⟨false,106872828377⟩,⟨false,107171263510⟩⟩,
        ⟨⟨true,10492661176⟩,⟨true,10454623238⟩⟩, ⟨⟨false,1044552828⟩,⟨false,1049229816⟩⟩,
        ⟨⟨true,106641588⟩,⟨true,106077514⟩⟩, ⟨⟨false,10911054⟩,⟨false,10978415⟩⟩,
        ⟨⟨true,1141931⟩,⟨true,1133790⟩⟩, ⟨⟨false,118716⟩,⟨false,119869⟩⟩,
        ⟨⟨true,12774⟩,⟨true,12422⟩⟩, ⟨⟨false,1221⟩,⟨false,1480⟩⟩, ⟨⟨true,291⟩,⟨true,38⟩⟩,
        ⟨⟨true,77⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12734263488670⟩,⟨false,12747134229372⟩⟩, [
        ⟨⟨false,12680526047611⟩,⟨false,12693418426635⟩⟩,
        ⟨⟨true,1138503915500⟩,⟨true,1136300412736⟩⟩,
        ⟨⟨false,107042046654⟩,⟨false,107342471556⟩⟩,
        ⟨⟨true,10466301753⟩,⟨true,10428229734⟩⟩, ⟨⟨false,1040137299⟩,⟨false,1044805312⟩⟩,
        ⟨⟨true,106114082⟩,⟨true,105551834⟩⟩, ⟨⟨false,10853296⟩,⟨false,10920451⟩⟩,
        ⟨⟨true,1135719⟩,⟨true,1127567⟩⟩, ⟨⟨false,118031⟩,⟨false,119229⟩⟩,
        ⟨⟨true,12734⟩,⟨true,12338⟩⟩, ⟨⟨false,1198⟩,⟨false,1507⟩⟩, ⟨⟨true,322⟩,⟨true,22⟩⟩], [
        ⟨⟨false,12734263488670⟩,⟨false,12747134229372⟩⟩,
        ⟨⟨true,1143742110198⟩,⟨true,1141535974127⟩⟩,
        ⟨⟨false,107564284261⟩,⟨false,107865429792⟩⟩,
        ⟨⟨true,10519419279⟩,⟨true,10481228323⟩⟩, ⟨⟨false,1045587111⟩,⟨false,1050272046⟩⟩,
        ⟨⟨true,106682588⟩,⟨true,106118092⟩⟩, ⟨⟨false,10912639⟩,⟨false,10980064⟩⟩,
        ⟨⟨true,1142019⟩,⟨true,1133830⟩⟩, ⟨⟨false,118700⟩,⟨false,119901⟩⟩,
        ⟨⟨true,12806⟩,⟨true,12406⟩⟩, ⟨⟨false,1205⟩,⟨false,1512⟩⟩, ⟨⟨true,323⟩,⟨true,22⟩⟩,
        ⟨⟨true,93⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13029475744672⟩,⟨false,13042438614593⟩⟩, [
        ⟨⟨false,12975655007871⟩,⟨false,12988639820293⟩⟩,
        ⟨⟨true,1145413933910⟩,⟨true,1143190601971⟩⟩,
        ⟨⟨false,107207846859⟩,⟨false,107509193998⟩⟩,
        ⟨⟨true,10470433940⟩,⟨true,10432327599⟩⟩, ⟨⟨false,1040240929⟩,⟨false,1044910147⟩⟩,
        ⟨⟨true,106116812⟩,⟨true,105554485⟩⟩, ⟨⟨false,10853342⟩,⟨false,10920545⟩⟩,
        ⟨⟨true,1135751⟩,⟨true,1127551⟩⟩, ⟨⟨false,118015⟩,⟨false,119261⟩⟩,
        ⟨⟨true,12766⟩,⟨true,12322⟩⟩, ⟨⟨false,1182⟩,⟨false,1539⟩⟩, ⟨⟨true,354⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13029475744672⟩,⟨false,13042438614593⟩⟩,
        ⟨⟨true,1150654185716⟩,⟨true,1148428221931⟩⟩,
        ⟨⟨false,107730136528⟩,⟨false,108032204420⟩⟩,
        ⟨⟨true,10523552818⟩,⟨true,10485327531⟩⟩, ⟨⟨false,1045690775⟩,⟨false,1050376916⟩⟩,
        ⟨⟨true,106685321⟩,⟨true,106120746⟩⟩, ⟨⟨false,10912685⟩,⟨false,10980158⟩⟩,
        ⟨⟨true,1142051⟩,⟨true,1133814⟩⟩, ⟨⟨false,118684⟩,⟨false,119933⟩⟩,
        ⟨⟨true,12838⟩,⟨true,12390⟩⟩, ⟨⟨false,1189⟩,⟨false,1544⟩⟩, ⟨⟨true,355⟩,⟨true,6⟩⟩,
        ⟨⟨true,109⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13208405123744⟩,⟨false,13221397274787⟩⟩, [
        ⟨⟨false,13154575543328⟩,⟨false,13167589699569⟩⟩,
        ⟨⟨true,1147034489472⟩,⟨true,1144800888814⟩⟩,
        ⟨⟨false,107225365459⟩,⟨false,107526923183⟩⟩,
        ⟨⟨true,10470647603⟩,⟨true,10432537477⟩⟩, ⟨⟨false,1040243571⟩,⟨false,1044912887⟩⟩,
        ⟨⟨true,106116875⟩,⟨true,105554499⟩⟩, ⟨⟨false,10853326⟩,⟨false,10920577⟩⟩,
        ⟨⟨true,1135783⟩,⟨true,1127535⟩⟩, ⟨⟨false,117999⟩,⟨false,119293⟩⟩,
        ⟨⟨true,12798⟩,⟨true,12306⟩⟩, ⟨⟨false,1166⟩,⟨false,1571⟩⟩, ⟨⟨true,386⟩,⟨false,10⟩⟩], [
        ⟨⟨false,13208405123744⟩,⟨false,13221397274787⟩⟩,
        ⟨⟨true,1152274847168⟩,⟨true,1150038614664⟩⟩,
        ⟨⟨false,107747656464⟩,⟨false,108049934957⟩⟩,
        ⟨⟨true,10523766498⟩,⟨true,10485537426⟩⟩, ⟨⟨false,1045693417⟩,⟨false,1050379656⟩⟩,
        ⟨⟨true,106685384⟩,⟨true,106120760⟩⟩, ⟨⟨false,10912669⟩,⟨false,10980190⟩⟩,
        ⟨⟨true,1142083⟩,⟨true,1133798⟩⟩, ⟨⟨false,118668⟩,⟨false,119965⟩⟩,
        ⟨⟨true,12870⟩,⟨true,12374⟩⟩, ⟨⟨false,1173⟩,⟨false,1576⟩⟩, ⟨⟨true,387⟩,⟨false,10⟩⟩,
        ⟨⟨true,125⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13315953413905⟩,⟨false,13328962164560⟩⟩, [
        ⟨⟨false,13262121330049⟩,⟨false,13275152111946⟩⟩,
        ⟨⟨true,1146456855656⟩,⟨true,1144217273440⟩⟩,
        ⟨⟨false,107230310193⟩,⟨false,107531939920⟩⟩,
        ⟨⟨true,10470599911⟩,⟨true,10432488761⟩⟩, ⟨⟨false,1040244047⟩,⟨false,1044913421⟩⟩,
        ⟨⟨true,106116890⟩,⟨true,105554466⟩⟩, ⟨⟨false,10853310⟩,⟨false,10920609⟩⟩,
        ⟨⟨true,1135800⟩,⟨true,1127504⟩⟩, ⟨⟨false,117983⟩,⟨false,119325⟩⟩,
        ⟨⟨true,12815⟩,⟨true,12275⟩⟩, ⟨⟨false,1150⟩,⟨false,1603⟩⟩, ⟨⟨true,403⟩,⟨false,41⟩⟩], [
        ⟨⟨false,13315953413905⟩,⟨false,13328962164560⟩⟩,
        ⟨⟨true,1151697189138⟩,⟨true,1149454975298⟩⟩,
        ⟨⟨false,107752601447⟩,⟨false,108054951945⟩⟩,
        ⟨⟨true,10523718803⟩,⟨true,10485488707⟩⟩, ⟨⟨false,1045693893⟩,⟨false,1050380190⟩⟩,
        ⟨⟨true,106685399⟩,⟨true,106120727⟩⟩, ⟨⟨false,10912653⟩,⟨false,10980222⟩⟩,
        ⟨⟨true,1142100⟩,⟨true,1133767⟩⟩, ⟨⟨false,118652⟩,⟨false,119997⟩⟩,
        ⟨⟨true,12887⟩,⟨true,12343⟩⟩, ⟨⟨false,1157⟩,⟨false,1608⟩⟩, ⟨⟨true,404⟩,⟨false,41⟩⟩,
        ⟨⟨true,141⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13380058692047⟩,⟨false,13393087478547⟩⟩, [
        ⟨⟨false,13326213321114⟩,⟨false,13339264206781⟩⟩,
        ⟨⟨true,1145183075593⟩,⟨true,1142939475561⟩⟩,
        ⟨⟨false,107256738660⟩,⟨false,107558517546⟩⟩,
        ⟨⟨true,10470029733⟩,⟨true,10431913787⟩⟩, ⟨⟨false,1040256762⟩,⟨false,1044926314⟩⟩,
        ⟨⟨true,106116621⟩,⟨true,105554145⟩⟩, ⟨⟨false,10853296⟩,⟨false,10920643⟩⟩,
        ⟨⟨true,1135816⟩,⟨true,1127472⟩⟩, ⟨⟨false,117967⟩,⟨false,119357⟩⟩,
        ⟨⟨true,12831⟩,⟨true,12243⟩⟩, ⟨⟨false,1134⟩,⟨false,1635⟩⟩, ⟨⟨true,419⟩,⟨false,73⟩⟩], [
        ⟨⟨false,13380058692047⟩,⟨false,13393087478547⟩⟩,
        ⟨⟨true,1150423122369⟩,⟨true,1148176891481⟩⟩,
        ⟨⟨false,107779036317⟩,⟨false,108081535973⟩⟩,
        ⟨⟨true,10523148475⟩,⟨true,10484913586⟩⟩, ⟨⟨false,1045706611⟩,⟨false,1050393086⟩⟩,
        ⟨⟨true,106685130⟩,⟨true,106120406⟩⟩, ⟨⟨false,10912639⟩,⟨false,10980256⟩⟩,
        ⟨⟨true,1142116⟩,⟨true,1133735⟩⟩, ⟨⟨false,118636⟩,⟨false,120029⟩⟩,
        ⟨⟨true,12903⟩,⟨true,12311⟩⟩, ⟨⟨false,1141⟩,⟨false,1640⟩⟩, ⟨⟨true,420⟩,⟨false,73⟩⟩,
        ⟨⟨true,157⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13417954214679⟩,⟨false,13431001007903⟩⟩, [
        ⟨⟨false,13364085946758⟩,⟨false,13377154909103⟩⟩,
        ⟨⟨true,1143878186981⟩,⟨true,1141631771276⟩⟩,
        ⟨⟨false,107302359956⟩,⟨false,107604315148⟩⟩,
        ⟨⟨true,10468411654⟩,⟨true,10430286841⟩⟩, ⟨⟨false,1040314926⟩,⟨false,1044984934⟩⟩,
        ⟨⟨true,106114526⟩,⟨true,105551983⟩⟩, ⟨⟨false,10853351⟩,⟨false,10920747⟩⟩,
        ⟨⟨true,1135832⟩,⟨true,1127440⟩⟩, ⟨⟨false,117951⟩,⟨false,119389⟩⟩,
        ⟨⟨true,12847⟩,⟨true,12211⟩⟩, ⟨⟨false,1118⟩,⟨false,1667⟩⟩, ⟨⟨true,435⟩,⟨false,105⟩⟩], [
        ⟨⟨false,13417954214679⟩,⟨false,13431001007903⟩⟩,
        ⟨⟨true,1149117421716⟩,⟨true,1146868376196⟩⟩,
        ⟨⟨false,107824686821⟩,⟨false,108127362781⟩⟩,
        ⟨⟨true,10521529332⟩,⟨true,10483285574⟩⟩, ⟨⟨false,1045764816⟩,⟨false,1050451747⟩⟩,
        ⟨⟨true,106683034⟩,⟨true,106118243⟩⟩, ⟨⟨false,10912694⟩,⟨false,10980360⟩⟩,
        ⟨⟨true,1142132⟩,⟨true,1133703⟩⟩, ⟨⟨false,118620⟩,⟨false,120061⟩⟩,
        ⟨⟨true,12919⟩,⟨true,12279⟩⟩, ⟨⟨false,1125⟩,⟨false,1672⟩⟩, ⟨⟨true,436⟩,⟨false,105⟩⟩,
        ⟨⟨true,173⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13440171236693⟩,⟨false,13453232297980⟩⟩, [
        ⟨⟨false,13386275926354⟩,⟨false,13399359211909⟩⟩,
        ⟨⟨true,1142788398364⟩,⟨true,1140539967098⟩⟩,
        ⟨⟨false,107356270469⟩,⟨false,107658396455⟩⟩,
        ⟨⟨true,10465725264⟩,⟨true,10427588542⟩⟩, ⟨⟨false,1040449736⟩,⟨false,1045120545⟩⟩,
        ⟨⟨true,106107736⟩,⟨true,105545099⟩⟩, ⟨⟨false,10853675⟩,⟨false,10921123⟩⟩,
        ⟨⟨true,1135840⟩,⟨true,1127399⟩⟩, ⟨⟨false,117935⟩,⟨false,119421⟩⟩,
        ⟨⟨true,12863⟩,⟨true,12179⟩⟩, ⟨⟨false,1102⟩,⟨false,1699⟩⟩, ⟨⟨true,451⟩,⟨false,137⟩⟩], [
        ⟨⟨false,13440171236693⟩,⟨false,13453232297980⟩⟩,
        ⟨⟨true,1148026285617⟩,⟨true,1145775225453⟩⟩,
        ⟨⟨false,107878664968⟩,⟨false,108181511754⟩⟩,
        ⟨⟨true,10518839527⟩,⟨true,10480583852⟩⟩, ⟨⟨false,1045899796⟩,⟨false,1050587531⟩⟩,
        ⟨⟨true,106676235⟩,⟨true,106111347⟩⟩, ⟨⟨false,10913018⟩,⟨false,10980736⟩⟩,
        ⟨⟨true,1142140⟩,⟨true,1133662⟩⟩, ⟨⟨false,118604⟩,⟨false,120093⟩⟩,
        ⟨⟨true,12935⟩,⟨true,12247⟩⟩, ⟨⟨false,1109⟩,⟨false,1704⟩⟩, ⟨⟨true,452⟩,⟨false,137⟩⟩,
        ⟨⟨true,189⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13453089008869⟩,⟨false,13466160581154⟩⟩, [
        ⟨⟨false,13399167228293⟩,⟨false,13412261061643⟩⟩,
        ⟨⟨true,1141965364934⟩,⟨true,1139715464386⟩⟩,
        ⟨⟨false,107409043790⟩,⟨false,107711320298⟩⟩,
        ⟨⟨true,10462326592⟩,⟨true,10424176565⟩⟩, ⟨⟨false,1040669554⟩,⟨false,1045341482⟩⟩,
        ⟨⟨true,106093477⟩,⟨true,105530710⟩⟩, ⟨⟨false,10854582⟩,⟨false,10922086⟩⟩,
        ⟨⟨true,1135803⟩,⟨true,1127314⟩⟩, ⟨⟨false,117919⟩,⟨false,119453⟩⟩,
        ⟨⟨true,12879⟩,⟨true,12147⟩⟩, ⟨⟨false,1086⟩,⟨false,1731⟩⟩, ⟨⟨true,467⟩,⟨false,169⟩⟩], [
        ⟨⟨false,13453089008869⟩,⟨false,13466160581154⟩⟩,
        ⟨⟨true,1147201547429⟩,⟨true,1144949018591⟩⟩,
        ⟨⟨false,107931548553⟩,⟨false,108234545949⟩⟩,
        ⟨⟨true,10515433691⟩,⟨true,10477164696⟩⟩, ⟨⟨false,1046120082⟩,⟨false,1050808940⟩⟩,
        ⟨⟨true,106661947⟩,⟨true,106096927⟩⟩, ⟨⟨false,10913929⟩,⟨false,10981700⟩⟩,
        ⟨⟨true,1142103⟩,⟨true,1133577⟩⟩, ⟨⟨false,118588⟩,⟨false,120125⟩⟩,
        ⟨⟨true,12951⟩,⟨true,12215⟩⟩, ⟨⟨false,1093⟩,⟨false,1736⟩⟩, ⟨⟨true,468⟩,⟨false,169⟩⟩,
        ⟨⟨true,205⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13460537927437⟩,⟨false,13473616871061⟩⟩, [
        ⟨⟨false,13406593034502⟩,⟨false,13419694260182⟩⟩,
        ⟨⟨true,1141381316999⟩,⟨true,1139130348053⟩⟩,
        ⟨⟨false,107455112490⟩,⟨false,107757514073⟩⟩,
        ⟨⟨true,10458682238⟩,⟨true,10420518934⟩⟩, ⟨⟨false,1040958678⟩,⟨false,1045631948⟩⟩,
        ⟨⟨true,106070494⟩,⟨true,105507558⟩⟩, ⟨⟨false,10856395⟩,⟨false,10923957⟩⟩,
        ⟨⟨true,1135679⟩,⟨true,1127142⟩⟩, ⟨⟨false,117905⟩,⟨false,119487⟩⟩,
        ⟨⟨true,12895⟩,⟨true,12115⟩⟩, ⟨⟨false,1070⟩,⟨false,1763⟩⟩, ⟨⟨true,483⟩,⟨false,201⟩⟩], [
        ⟨⟨false,13460537927437⟩,⟨false,13473616871061⟩⟩,
        ⟨⟨true,1146615671085⟩,⟨true,1144362073911⟩⟩,
        ⟨⟨false,107977762315⟩,⟨false,108280884918⟩⟩,
        ⟨⟨true,10511777796⟩,⟨true,10473495503⟩⟩, ⟨⟨false,1046410125⟩,⟨false,1051100330⟩⟩,
        ⟨⟨true,106638889⟩,⟨true,106073699⟩⟩, ⟨⟨false,10915746⟩,⟨false,10983578⟩⟩,
        ⟨⟨true,1141979⟩,⟨true,1133405⟩⟩, ⟨⟨false,118574⟩,⟨false,120159⟩⟩,
        ⟨⟨true,12967⟩,⟨true,12183⟩⟩, ⟨⟨false,1077⟩,⟨false,1768⟩⟩, ⟨⟨true,484⟩,⟨false,201⟩⟩,
        ⟨⟨true,221⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13464797859377⟩,⟨false,13477881786777⟩⟩, [
        ⟨⟨false,13410834304912⟩,⟨false,13423940524091⟩⟩,
        ⟨⟨true,1140984619968⟩,⟨true,1138732888290⟩⟩,
        ⟨⟨false,107492293431⟩,⟨false,107794794938⟩⟩,
        ⟨⟨true,10455190253⟩,⟨true,10417014658⟩⟩, ⟨⟨false,1041287317⟩,⟨false,1045962037⟩⟩,
        ⟨⟨true,106039521⟩,⟨true,105476380⟩⟩, ⟨⟨false,10859300⟩,⟨false,10926928⟩⟩,
        ⟨⟨true,1135426⟩,⟨true,1126838⟩⟩, ⟨⟨false,117908⟩,⟨false,119538⟩⟩,
        ⟨⟨true,12911⟩,⟨true,12083⟩⟩, ⟨⟨false,1054⟩,⟨false,1795⟩⟩, ⟨⟨true,499⟩,⟨false,233⟩⟩], [
        ⟨⟨false,13464797859377⟩,⟨false,13477881786777⟩⟩,
        ⟨⟨true,1146217221323⟩,⟨true,1143962860972⟩⟩,
        ⟨⟨false,108015108217⟩,⟨false,108318330919⟩⟩,
        ⟨⟨true,10508270255⟩,⟨true,10469975637⟩⟩, ⟨⟨false,1046740232⟩,⟨false,1051431892⟩⟩,
        ⟨⟨true,106607776⟩,⟨true,106042378⟩⟩, ⟨⟨false,10918665⟩,⟨false,10986562⟩⟩,
        ⟨⟨true,1141724⟩,⟨true,1133101⟩⟩, ⟨⟨false,118577⟩,⟨false,120210⟩⟩,
        ⟨⟨true,12983⟩,⟨true,12151⟩⟩, ⟨⟨false,1061⟩,⟨false,1800⟩⟩, ⟨⟨true,500⟩,⟨false,233⟩⟩,
        ⟨⟨true,237⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13467213965035⟩,⟨false,13480301165501⟩⟩, [
        ⟨⟨false,13413236191088⟩,⟨false,13426345685992⟩⟩,
        ⟨⟨true,1140724044485⟩,⟨true,1138471779686⟩⟩,
        ⟨⟨false,107520606652⟩,⟨false,107823185774⟩⟩,
        ⟨⟨true,10452109088⟩,⟨true,10413922765⟩⟩, ⟨⟨false,1041623132⟩,⟨false,1046299303⟩⟩,
        ⟨⟨true,106002880⟩,⟨true,105439514⟩⟩, ⟨⟨false,10863284⟩,⟨false,10930984⟩⟩,
        ⟨⟨true,1135010⟩,⟨true,1126374⟩⟩, ⟨⟨false,117932⟩,⟨false,119610⟩⟩,
        ⟨⟨true,12927⟩,⟨true,12051⟩⟩, ⟨⟨false,1038⟩,⟨false,1827⟩⟩, ⟨⟨true,515⟩,⟨false,265⟩⟩], [
        ⟨⟨false,13467213965035⟩,⟨false,13480301165501⟩⟩,
        ⟨⟨true,1145955098374⟩,⟨true,1143700204101⟩⟩,
        ⟨⟨false,108043590107⟩,⟨false,108346890633⟩⟩,
        ⟨⟨true,10505170677⟩,⟨true,10466865293⟩⟩, ⟨⟨false,1047078058⟩,⟨false,1051771177⟩⟩,
        ⟨⟨true,106570918⟩,⟨true,106005288⟩⟩, ⟨⟨false,10922673⟩,⟨false,10990640⟩⟩,
        ⟨⟨true,1141308⟩,⟨true,1132632⟩⟩, ⟨⟨false,118601⟩,⟨false,120282⟩⟩,
        ⟨⟨true,12999⟩,⟨true,12119⟩⟩, ⟨⟨false,1045⟩,⟨false,1832⟩⟩, ⟨⟨true,516⟩,⟨false,265⟩⟩,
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
        (hz : (⟨⟨false,893353197568⟩,⟨false,903170265673⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,893353197568⟩,⟨false,903170265673⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z101B1
