import Discharge.CalEarly.P3Z47D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z47B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z47D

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

private def midA : Iv := ⟨⟨false,22527988583301⟩,⟨false,22530025996328⟩⟩
private def halfA : Iv := ⟨⟨false,4010231373363⟩,⟨false,4010294496239⟩⟩
private def midB : Iv := ⟨⟨false,30655137592539⟩,⟨false,30656187860491⟩⟩
private def halfB : Iv := ⟨⟨false,4115867367925⟩,⟨false,4116917635877⟩⟩
private def midDiff : Iv := ⟨⟨true,8127149009241⟩,⟨true,8126161864161⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136653076369⟩,⟨true,4136600635385⟩⟩,
    ⟨⟨false,131977026794⟩,⟨false,131977947436⟩⟩, ⟨⟨false,1172755823⟩,⟨false,1172846615⟩⟩,
    ⟨⟨true,13621810⟩,⟨true,13621687⟩⟩, ⟨⟨true,1041147⟩,⟨true,1041055⟩⟩,
    ⟨⟨false,10950⟩,⟨false,10954⟩⟩, ⟨⟨false,1347⟩,⟨false,1350⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4136599987851⟩,⟨false,4136653759809⟩⟩,
    ⟨⟨false,130846278282⟩,⟨false,130882267514⟩⟩, ⟨⟨false,1437772353⟩,⟨false,1438439194⟩⟩,
    ⟨⟨true,12091572⟩,⟨true,12079241⟩⟩, ⟨⟨true,1273494⟩,⟨true,1272253⟩⟩,
    ⟨⟨false,5155⟩,⟨false,5177⟩⟩, ⟨⟨false,1927⟩,⟨false,1935⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1799663143845⟩,⟨false,1800253136712⟩⟩, [
        ⟨⟨false,1788368828117⟩,⟨false,1788964157739⟩⟩,
        ⟨⟨true,200605835310⟩,⟨true,200446899680⟩⟩,
        ⟨⟨false,22497716172⟩,⟨false,22526133439⟩⟩, ⟨⟨true,2532946568⟩,⟨true,2528537731⟩⟩,
        ⟨⟨false,284568292⟩,⟨false,285204196⟩⟩, ⟨⟨true,32156576⟩,⟨true,32068802⟩⟩,
        ⟨⟨false,3618671⟩,⟨false,3630457⟩⟩, ⟨⟨true,410423⟩,⟨true,408850⟩⟩,
        ⟨⟨false,46237⟩,⟨false,46472⟩⟩, ⟨⟨true,5288⟩,⟨true,5217⟩⟩,
        ⟨⟨false,571⟩,⟨false,623⟩⟩, ⟨⟨true,92⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1799663143845⟩,⟨false,1800253136712⟩⟩,
        ⟨⟨true,201875233901⟩,⟨true,201716287705⟩⟩,
        ⟨⟨false,22640577592⟩,⟨false,22669066193⟩⟩, ⟨⟨true,2549062271⟩,⟨true,2544637325⟩⟩,
        ⟨⟨false,286385007⟩,⟨false,287023655⟩⟩, ⟨⟨true,32362260⟩,⟨true,32274073⟩⟩,
        ⟨⟨false,3641895⟩,⟨false,3653744⟩⟩, ⟨⟨true,413067⟩,⟨true,411482⟩⟩,
        ⟨⟨false,46539⟩,⟨false,46771⟩⟩, ⟨⟨true,5322⟩,⟨true,5250⟩⟩,
        ⟨⟨false,574⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3112733891103⟩,⟨false,3113704546989⟩⟩, [
        ⟨⟨false,3095186970443⟩,⟨false,3096166858816⟩⟩,
        ⟨⟨true,328212974892⟩,⟨true,327949199109⟩⟩,
        ⟨⟨false,34960519643⟩,⟨false,35005930977⟩⟩, ⟨⟨true,3755681866⟩,⟨true,3748931843⟩⟩,
        ⟨⟨false,404286778⟩,⟨false,405220420⟩⟩, ⟨⟨true,43957586⟩,⟨true,43833678⟩⟩,
        ⟨⟨false,4776812⟩,⟨false,4792874⟩⟩, ⟨⟨true,525133⟩,⟨true,523039⟩⟩,
        ⟨⟨false,57494⟩,⟨false,57828⟩⟩, ⟨⟨true,6435⟩,⟨true,6311⟩⟩,
        ⟨⟨false,659⟩,⟨false,760⟩⟩, ⟨⟨true,128⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3112733891103⟩,⟨false,3113704546989⟩⟩,
        ⟨⟨true,330094610213⟩,⟨true,329830865164⟩⟩,
        ⟨⟨false,35163444917⟩,⟨false,35208957696⟩⟩, ⟨⟨true,3777706561⟩,⟨true,3770934033⟩⟩,
        ⟨⟨false,406684560⟩,⟨false,407621919⟩⟩, ⟨⟨true,44220706⟩,⟨true,44096246⟩⟩,
        ⟨⟨false,4805693⟩,⟨false,4821839⟩⟩, ⟨⟨true,528340⟩,⟨true,526228⟩⟩,
        ⟨⟨false,57854⟩,⟨false,58185⟩⟩, ⟨⟨true,6475⟩,⟨true,6347⟩⟩,
        ⟨⟨false,662⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4062849911182⟩,⟨false,4064060012849⟩⟩, [
        ⟨⟨false,4042025272763⟩,⟨false,4043247271556⟩⟩,
        ⟨⟨true,406851092562⟩,⟨true,406518477947⟩⟩,
        ⟨⟨false,41496916364⟩,⟨false,41552228495⟩⟩, ⟨⟨true,4302017851⟩,⟨true,4294083970⟩⟩,
        ⟨⟨false,449866589⟩,⟨false,450930025⟩⟩, ⟨⟨true,47791300⟩,⟨true,47653829⟩⟩,
        ⟨⟨false,5097736⟩,⟨false,5115196⟩⟩, ⟨⟨true,552309⟩,⟨true,550050⟩⟩,
        ⟨⟨false,59750⟩,⟨false,60143⟩⟩, ⟨⟨true,6654⟩,⟨true,6480⟩⟩,
        ⟨⟨false,651⟩,⟨false,801⟩⟩, ⟨⟨true,160⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4062849911182⟩,⟨false,4064060012849⟩⟩,
        ⟨⟨true,409006057639⟩,⟨true,408673515906⟩⟩,
        ⟨⟨false,41722698254⟩,⟨false,41778123774⟩⟩, ⟨⟨true,4325960565⟩,⟨true,4318001849⟩⟩,
        ⟨⟨false,452425316⟩,⟨false,453492779⟩⟩, ⟨⟨true,48068007⟩,⟨true,47929955⟩⟩,
        ⟨⟨false,5127760⟩,⟨false,5145310⟩⟩, ⟨⟨true,555615⟩,⟨true,553334⟩⟩,
        ⟨⟨false,60120⟩,⟨false,60510⟩⟩, ⟨⟨true,6695⟩,⟨true,6516⟩⟩,
        ⟨⟨false,654⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4744649548720⟩,⟨false,4746005677390⟩⟩, [
        ⟨⟨false,4722227025891⟩,⟨false,4723596757746⟩⟩,
        ⟨⟨true,453371012523⟩,⟨true,452993274176⟩⟩,
        ⟨⟨false,44684389832⟩,⟨false,44745281956⟩⟩, ⟨⟨true,4522007890⟩,⟨true,4513513036⟩⟩,
        ⟨⟨false,465027406⟩,⟨false,466142251⟩⟩, ⟨⟨true,48846992⟩,⟨true,48705024⟩⟩,
        ⟨⟨false,5170860⟩,⟨false,5188727⟩⟩, ⟨⟨true,557466⟩,⟨true,555134⟩⟩,
        ⟨⟨false,60083⟩,⟨false,60529⟩⟩, ⟨⟨true,6703⟩,⟨true,6481⟩⟩,
        ⟨⟨false,635⟩,⟨false,833⟩⟩, ⟨⟨true,192⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4744649548720⟩,⟨false,4746005677390⟩⟩,
        ⟨⟨true,455635949939⟩,⟨true,455258312788⟩⟩,
        ⟨⟨false,44917771950⟩,⟨false,44978781859⟩⟩, ⟨⟨true,4546478351⟩,⟨true,4537957892⟩⟩,
        ⟨⟨false,467622800⟩,⟨false,468741756⟩⟩, ⟨⟨true,49126268⟩,⟨true,48983709⟩⟩,
        ⟨⟨false,5201062⟩,⟨false,5219020⟩⟩, ⟨⟨true,560787⟩,⟨true,558431⟩⟩,
        ⟨⟨false,60454⟩,⟨false,60896⟩⟩, ⟨⟨true,6744⟩,⟨true,6517⟩⟩,
        ⟨⟨false,638⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5229858161085⟩,⟨false,5231299874247⟩⟩, [
        ⟨⟨false,5206733528218⟩,⟨false,5208189853483⟩⟩,
        ⟨⟨true,479370348436⟩,⟨true,478963010485⟩⟩,
        ⟨⟨false,46085062171⟩,⟨false,46148952723⟩⟩, ⟨⟨true,4598252740⟩,⟨true,4589516037⟩⟩,
        ⟨⟨false,469175583⟩,⟨false,470308146⟩⟩, ⟨⟨true,49075911⟩,⟨true,48932682⟩⟩,
        ⟨⟨false,5183404⟩,⟨false,5201389⟩⟩, ⟨⟨true,558192⟩,⟨true,555807⟩⟩,
        ⟨⟨false,60098⟩,⟨false,60592⟩⟩, ⟨⟨true,6735⟩,⟨true,6465⟩⟩,
        ⟨⟨false,619⟩,⟨false,865⟩⟩, ⟨⟨true,224⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5229858161085⟩,⟨false,5231299874247⟩⟩,
        ⟨⟨true,481673369007⟩,⟨true,481266146901⟩⟩,
        ⟨⟨false,46320523643⟩,⟨false,46384533448⟩⟩, ⟨⟨true,4622837540⟩,⟨true,4614075018⟩⟩,
        ⟨⟨false,471777274⟩,⟨false,472913967⟩⟩, ⟨⟨true,49355537⟩,⟨true,49211716⟩⟩,
        ⟨⟨false,5213629⟩,⟨false,5231701⟩⟩, ⟨⟨true,561513⟩,⟨true,559104⟩⟩,
        ⟨⟨false,60469⟩,⟨false,60959⟩⟩, ⟨⟨true,6776⟩,⟨true,6501⟩⟩,
        ⟨⟨false,622⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5572303961699⟩,⟨false,5573793152263⟩⟩, [
        ⟨⟨false,5548917825631⟩,⟨false,5550422162336⟩⟩,
        ⟨⟨true,492669050738⟩,⟨true,492242219755⟩⟩,
        ⟨⟨false,46606579391⟩,⟨false,46671963192⟩⟩, ⟨⟨true,4619057974⟩,⟨true,4610231623⟩⟩,
        ⟨⟨false,470007256⟩,⟨false,471144721⟩⟩, ⟨⟨true,49109901⟩,⟨true,48966389⟩⟩,
        ⟨⟨false,5184763⟩,⟨false,5202805⟩⟩, ⟨⟨true,558273⟩,⟨true,555839⟩⟩,
        ⟨⟨false,60082⟩,⟨false,60624⟩⟩, ⟨⟨true,6767⟩,⟨true,6449⟩⟩,
        ⟨⟨false,603⟩,⟨false,897⟩⟩, ⟨⟨true,256⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5572303961699⟩,⟨false,5573793152263⟩⟩,
        ⟨⟨true,494982452901⟩,⟨true,494555743425⟩⟩,
        ⟨⟨false,46842457888⟩,⟨false,46907961357⟩⟩, ⟨⟨true,4643659731⟩,⟨true,4634807514⟩⟩,
        ⟨⟨false,472609638⟩,⟨false,473751236⟩⟩, ⟨⟨true,49389556⟩,⟨true,49245452⟩⟩,
        ⟨⟨false,5214988⟩,⟨false,5233118⟩⟩, ⟨⟨true,561594⟩,⟨true,559136⟩⟩,
        ⟨⟨false,60453⟩,⟨false,60991⟩⟩, ⟨⟨true,6808⟩,⟨true,6485⟩⟩,
        ⟨⟨false,606⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5811992240740⟩,⟨false,5813505626372⟩⟩, [
        ⟨⟨false,5788534931710⟩,⟨false,5790063695356⟩⟩,
        ⟨⟨true,498419818144⟩,⟨true,497980055731⟩⟩,
        ⟨⟨false,46748348742⟩,⟨false,46814374876⟩⟩, ⟨⟨true,4622684709⟩,⟨true,4613833360⟩⟩,
        ⟨⟨false,470100977⟩,⟨false,471239362⟩⟩, ⟨⟨true,49112441⟩,⟨true,48968859⟩⟩,
        ⟨⟨false,5184806⟩,⟨false,5202896⟩⟩, ⟨⟨true,558305⟩,⟨true,555823⟩⟩,
        ⟨⟨false,60066⟩,⟨false,60656⟩⟩, ⟨⟨true,6799⟩,⟨true,6433⟩⟩,
        ⟨⟨false,587⟩,⟨false,929⟩⟩, ⟨⟨true,288⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5811992240740⟩,⟨false,5813505626372⟩⟩,
        ⟨⟨true,500735027094⟩,⟨true,500295387462⟩⟩,
        ⟨⟨false,46984274291⟩,⟨false,47050420187⟩⟩, ⟨⟨true,4647287720⟩,⟨true,4638410501⟩⟩,
        ⟨⟨false,472703395⟩,⟨false,473845911⟩⟩, ⟨⟨true,49392098⟩,⟨true,49247923⟩⟩,
        ⟨⟨false,5215031⟩,⟨false,5233209⟩⟩, ⟨⟨true,561626⟩,⟨true,559120⟩⟩,
        ⟨⟨false,60437⟩,⟨false,61023⟩⟩, ⟨⟨true,6840⟩,⟨true,6469⟩⟩,
        ⟨⟨false,590⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5978369266780⟩,⟨false,5979893182839⟩⟩, [
        ⟨⟨false,5954903590541⟩,⟨false,5956442939213⟩⟩,
        ⟨⟨true,499928612454⟩,⟨true,499480182281⟩⟩,
        ⟨⟨false,46764937274⟩,⟨false,46831144705⟩⟩, ⟨⟨true,4622891095⟩,⟨true,4614036403⟩⟩,
        ⟨⟨false,470103592⟩,⟨false,471242072⟩⟩, ⟨⟨true,49112504⟩,⟨true,48968874⟩⟩,
        ⟨⟨false,5184790⟩,⟨false,5202928⟩⟩, ⟨⟨true,558337⟩,⟨true,555807⟩⟩,
        ⟨⟨false,60050⟩,⟨false,60688⟩⟩, ⟨⟨true,6831⟩,⟨true,6417⟩⟩,
        ⟨⟨false,571⟩,⟨false,961⟩⟩, ⟨⟨true,320⟩,⟨false,66⟩⟩], [
        ⟨⟨false,5978369266780⟩,⟨false,5979893182839⟩⟩,
        ⟨⟨true,502243923768⟩,⟨true,501795616364⟩⟩,
        ⟨⟨false,47000864150⟩,⟨false,47067191353⟩⟩, ⟨⟨true,4647494125⟩,⟨true,4638613560⟩⟩,
        ⟨⟨false,472706010⟩,⟨false,473848621⟩⟩, ⟨⟨true,49392161⟩,⟨true,49247938⟩⟩,
        ⟨⟨false,5215015⟩,⟨false,5233241⟩⟩, ⟨⟨true,561658⟩,⟨true,559104⟩⟩,
        ⟨⟨false,60421⟩,⟨false,61055⟩⟩, ⟨⟨true,6872⟩,⟨true,6453⟩⟩,
        ⟨⟨false,574⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6092900368293⟩,⟨false,6094431491515⟩⟩, [
        ⟨⟨false,6069431581040⟩,⟨false,6070978164347⟩⟩,
        ⟨⟨true,499249704054⟩,⟨true,498795378335⟩⟩,
        ⟨⟨false,46771092023⟩,⟨false,46837378756⟩⟩, ⟨⟨true,4622828171⟩,⟨true,4613972275⟩⟩,
        ⟨⟨false,470104263⟩,⟨false,471242804⟩⟩, ⟨⟨true,49112517⟩,⟨true,48968839⟩⟩,
        ⟨⟨false,5184774⟩,⟨false,5202960⟩⟩, ⟨⟨true,558354⟩,⟨true,555776⟩⟩,
        ⟨⟨false,60034⟩,⟨false,60720⟩⟩, ⟨⟨true,6848⟩,⟨true,6386⟩⟩,
        ⟨⟨false,555⟩,⟨false,993⟩⟩, ⟨⟨true,337⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6092900368293⟩,⟨false,6094431491515⟩⟩,
        ⟨⟨true,501564983462⟩,⟨true,501110780792⟩⟩,
        ⟨⟨false,47007019250⟩,⟨false,47073425753⟩⟩, ⟨⟨true,4647431196⟩,⟨true,4638549429⟩⟩,
        ⟨⟨false,472706681⟩,⟨false,473849353⟩⟩, ⟨⟨true,49392174⟩,⟨true,49247903⟩⟩,
        ⟨⟨false,5214999⟩,⟨false,5233273⟩⟩, ⟨⟨true,561675⟩,⟨true,559073⟩⟩,
        ⟨⟨false,60405⟩,⟨false,61087⟩⟩, ⟨⟨true,6889⟩,⟨true,6422⟩⟩,
        ⟨⟨false,558⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6171087617391⟩,⟨false,6172626945234⟩⟩, [
        ⟨⟨false,6147600790553⟩,⟨false,6149155656085⟩⟩,
        ⟨⟨true,497608847638⟩,⟨true,497150447098⟩⟩,
        ⟨⟨false,46807007613⟩,⟨false,46873456680⟩⟩, ⟨⟨true,4622011860⟩,⟨true,4613150289⟩⟩,
        ⟨⟨false,470123425⟩,⟨false,471262174⟩⟩, ⟨⟨true,49112076⟩,⟨true,48968347⟩⟩,
        ⟨⟨false,5184764⟩,⟨false,5202998⟩⟩, ⟨⟨true,558370⟩,⟨true,555744⟩⟩,
        ⟨⟨false,60018⟩,⟨false,60752⟩⟩, ⟨⟨true,6864⟩,⟨true,6354⟩⟩,
        ⟨⟨false,539⟩,⟨false,1025⟩⟩, ⟨⟨true,353⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6171087617391⟩,⟨false,6172626945234⟩⟩,
        ⟨⟨true,499923716899⟩,⟨true,499465440440⟩⟩,
        ⟨⟨false,47042944474⟩,⟨false,47109513312⟩⟩, ⟨⟨true,4646614651⟩,⟨true,4637727211⟩⟩,
        ⟨⟨false,472725850⟩,⟨false,473868731⟩⟩, ⟨⟨true,49391733⟩,⟨true,49247411⟩⟩,
        ⟨⟨false,5214989⟩,⟨false,5233311⟩⟩, ⟨⟨true,561691⟩,⟨true,559041⟩⟩,
        ⟨⟨false,60389⟩,⟨false,61119⟩⟩, ⟨⟨true,6905⟩,⟨true,6390⟩⟩,
        ⟨⟨false,542⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6224022259046⟩,⟨false,6225569381699⟩⟩, [
        ⟨⟨false,6200500316014⟩,⟨false,6202063066726⟩⟩,
        ⟨⟨true,495698103155⟩,⟨true,495236848795⟩⟩,
        ⟨⟨false,46877027507⟩,⟨false,46943671689⟩⟩, ⟨⟨true,4619409711⟩,⟨true,4610537501⟩⟩,
        ⟨⟨false,470221412⟩,⟨false,471360743⟩⟩, ⟨⟨true,49108359⟩,⟨true,48964561⟩⟩,
        ⟨⟨false,5184885⟩,⟨false,5203167⟩⟩, ⟨⟨true,558386⟩,⟨true,555712⟩⟩,
        ⟨⟨false,60002⟩,⟨false,60784⟩⟩, ⟨⟨true,6880⟩,⟨true,6322⟩⟩,
        ⟨⟨false,523⟩,⟨false,1057⟩⟩, ⟨⟨true,369⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6224022259046⟩,⟨false,6225569381699⟩⟩,
        ⟨⟨true,498011667389⟩,⟨true,497550538761⟩⟩,
        ⟨⟨false,47113013529⟩,⟨false,47179777473⟩⟩, ⟨⟨true,4644010625⟩,⟨true,4635112546⟩⟩,
        ⟨⟨false,472823907⟩,⟨false,473967372⟩⟩, ⟨⟨true,49388014⟩,⟨true,49243621⟩⟩,
        ⟨⟨false,5215110⟩,⟨false,5233480⟩⟩, ⟨⟨true,561707⟩,⟨true,559009⟩⟩,
        ⟨⟨false,60373⟩,⟨false,61151⟩⟩, ⟨⟨true,6921⟩,⟨true,6358⟩⟩,
        ⟨⟨false,526⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6259563743987⟩,⟨false,6261117615306⟩⟩, [
        ⟨⟨false,6235994608584⟩,⟨false,6237564191444⟩⟩,
        ⟨⟨true,493876722836⟩,⟨true,493413446937⟩⟩,
        ⟨⟨false,46971167446⟩,⟨false,47038005532⟩⟩, ⟨⟨true,4614508905⟩,⟨true,4605622220⟩⟩,
        ⟨⟨false,470478321⟩,⟨false,471618682⟩⟩, ⟨⟨true,49094821⟩,⟨true,48950911⟩⟩,
        ⟨⟨false,5185582⟩,⟨false,5203916⟩⟩, ⟨⟨true,558371⟩,⟨true,555649⟩⟩,
        ⟨⟨false,59986⟩,⟨false,60816⟩⟩, ⟨⟨true,6896⟩,⟨true,6290⟩⟩,
        ⟨⟨false,507⟩,⟨false,1089⟩⟩, ⟨⟨true,385⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6259563743987⟩,⟨false,6261117615306⟩⟩,
        ⟨⟨true,496187830390⟩,⟨true,495724682142⟩⟩,
        ⟨⟨false,47207282269⟩,⟨false,47274240120⟩⟩, ⟨⟨true,4639103021⟩,⟨true,4630190458⟩⟩,
        ⟨⟨false,473081176⟩,⟨false,474225673⟩⟩, ⟨⟨true,49374458⟩,⟨true,49229950⟩⟩,
        ⟨⟨false,5215807⟩,⟨false,5234229⟩⟩, ⟨⟨true,561692⟩,⟨true,558946⟩⟩,
        ⟨⟨false,60357⟩,⟨false,61183⟩⟩, ⟨⟨true,6937⟩,⟨true,6326⟩⟩,
        ⟨⟨false,510⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6283229626648⟩,⟨false,6284789007845⟩⟩, [
        ⟨⟨false,6259607800349⟩,⟨false,6261182961394⟩⟩,
        ⟨⟨true,492304702540⟩,⟨true,491839982375⟩⟩,
        ⟨⟨false,47076274044⟩,⟨false,47143287382⟩⟩, ⟨⟨true,4607450847⟩,⟨true,4598547345⟩⟩,
        ⟨⟨false,470954301⟩,⟨false,472096162⟩⟩, ⟨⟨true,49062606⟩,⟨true,48918526⟩⟩,
        ⟨⟨false,5187750⟩,⟨false,5206143⟩⟩, ⟨⟨true,558244⟩,⟨true,555474⟩⟩,
        ⟨⟨false,59972⟩,⟨false,60850⟩⟩, ⟨⟨true,6912⟩,⟨true,6258⟩⟩,
        ⟨⟨false,491⟩,⟨false,1121⟩⟩, ⟨⟨true,401⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6283229626648⟩,⟨false,6284789007845⟩⟩,
        ⟨⟨true,494612271915⟩,⟨true,494147681213⟩⟩,
        ⟨⟨false,47312627484⟩,⟨false,47379760632⟩⟩, ⟨⟨true,4632028802⟩,⟨true,4623099408⟩⟩,
        ⟨⟨false,473558256⟩,⟨false,474704253⟩⟩, ⟨⟨true,49342168⟩,⟨true,49197492⟩⟩,
        ⟨⟨false,5217982⟩,⟨false,5236460⟩⟩, ⟨⟨true,561565⟩,⟨true,558771⟩⟩,
        ⟨⟨false,60343⟩,⟨false,61217⟩⟩, ⟨⟨true,6953⟩,⟨true,6294⟩⟩,
        ⟨⟨false,494⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6298857554246⟩,⟨false,6300421249818⟩⟩, [
        ⟨⟨false,6275183193853⟩,⟨false,6276762720626⟩⟩,
        ⟨⟨true,491029133443⟩,⟨true,490563366237⟩⟩,
        ⟨⟨false,47181037304⟩,⟨false,47248200529⟩⟩, ⟨⟨true,4598821632⟩,⟨true,4589900644⟩⟩,
        ⟨⟨false,471667121⟩,⟨false,472810861⟩⟩, ⟨⟨true,49003576⟩,⟨true,48859261⟩⟩,
        ⟨⟨false,5192631⟩,⟨false,5211091⟩⟩, ⟨⟨true,557858⟩,⟨true,555038⟩⟩,
        ⟨⟨false,59982⟩,⟨false,60909⟩⟩, ⟨⟨true,6928⟩,⟨true,6226⟩⟩,
        ⟨⟨false,475⟩,⟨false,1153⟩⟩, ⟨⟨true,417⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6298857554246⟩,⟨false,6300421249818⟩⟩,
        ⟨⟨true,493332375599⟩,⟨true,492866739535⟩⟩,
        ⟨⟨false,47417748199⟩,⟨false,47485031313⟩⟩, ⟨⟨true,4623369972⟩,⟨true,4614423072⟩⟩,
        ⟨⟨false,474273536⟩,⟨false,475421415⟩⟩, ⟨⟨true,49282933⟩,⟨true,49138022⟩⟩,
        ⟨⟨false,5222880⟩,⟨false,5241425⟩⟩, ⟨⟨true,561177⟩,⟨true,558335⟩⟩,
        ⟨⟨false,60353⟩,⟨false,61276⟩⟩, ⟨⟨true,6969⟩,⟨true,6262⟩⟩,
        ⟨⟨false,478⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6309092171806⟩,⟨false,6310659138644⟩⟩, [
        ⟨⟨false,6285369348936⟩,⟨false,6286952183005⟩⟩,
        ⟨⟨true,490038209719⟩,⟨true,489571669797⟩⟩,
        ⟨⟨false,47277632909⟩,⟨false,47344919735⟩⟩, ⟨⟨true,4589386032⟩,⟨true,4580448149⟩⟩,
        ⟨⟨false,472590706⟩,⟨false,473736573⟩⟩, ⟨⟨true,48913008⟩,⟨true,48768396⟩⟩,
        ⟨⟨false,5201511⟩,⟨false,5220046⟩⟩, ⟨⟨true,557005⟩,⟨true,554135⟩⟩,
        ⟨⟨false,60044⟩,⟨false,61020⟩⟩, ⟨⟨true,6944⟩,⟨true,6194⟩⟩,
        ⟨⟨false,459⟩,⟨false,1185⟩⟩, ⟨⟨true,433⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6309092171806⟩,⟨false,6310659138644⟩⟩,
        ⟨⟨true,492336717889⟩,⟨true,491870310321⟩⟩,
        ⟨⟨false,47514807180⟩,⟨false,47582214025⟩⟩, ⟨⟨true,4613888919⟩,⟨true,4604925091⟩⟩,
        ⟨⟨false,475201590⟩,⟨false,476351598⟩⟩, ⟨⟨true,49191925⟩,⟨true,49046715⟩⟩,
        ⟨⟨false,5231804⟩,⟨false,5250425⟩⟩, ⟨⟨true,560322⟩,⟨true,557427⟩⟩,
        ⟨⟨false,60416⟩,⟨false,61387⟩⟩, ⟨⟨true,6985⟩,⟨true,6230⟩⟩,
        ⟨⟨false,462⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6315739289851⟩,⟨false,6317308672899⟩⟩, [
        ⟨⟨false,6291974264056⟩,⟨false,6293559537964⟩⟩,
        ⟨⟨true,489293647202⟩,⟨true,488826539522⟩⟩,
        ⟨⟨false,47361695572⟩,⟨false,47429081566⟩⟩, ⟨⟨true,4579880583⟩,⟨true,4570927229⟩⟩,
        ⟨⟨false,473667198⟩,⟨false,474815324⟩⟩, ⟨⟨true,48790923⟩,⟨true,48645963⟩⟩,
        ⟨⟨false,5215360⟩,⟨false,5233982⟩⟩, ⟨⟨true,555451⟩,⟨true,552529⟩⟩,
        ⟨⟨false,60200⟩,⟨false,61224⟩⟩, ⟨⟨true,6947⟩,⟨true,6149⟩⟩,
        ⟨⟨false,443⟩,⟨false,1217⟩⟩, ⟨⟨true,449⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6315739289851⟩,⟨false,6317308672899⟩⟩,
        ⟨⟨true,491587383127⟩,⟨true,491120408480⟩⟩,
        ⟨⟨false,47599410305⟩,⟨false,47666916494⟩⟩, ⟨⟨true,4604322167⟩,⟨true,4595342820⟩⟩,
        ⟨⟨false,476285048⟩,⟨false,477437322⟩⟩, ⟨⟨true,49069049⟩,⟨true,48923489⟩⟩,
        ⟨⟨false,5245744⟩,⟨false,5264451⟩⟩, ⟨⟨true,558759⟩,⟨true,555807⟩⟩,
        ⟨⟨false,60572⟩,⟨false,61592⟩⟩, ⟨⟨true,6988⟩,⟨true,6185⟩⟩,
        ⟨⟨false,446⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5425141043008⟩,⟨false,5431679766537⟩⟩, [
        ⟨⟨false,5391697855551⟩,⟨false,5398241523168⟩⟩,
        ⟨⟨true,599940089759⟩,⟨true,598756176352⟩⟩,
        ⟨⟨false,66582350192⟩,⟨false,66765552562⟩⟩, ⟨⟨true,7440124500⟩,⟨true,7413905471⟩⟩,
        ⟨⟨false,826622232⟩,⟨false,830203391⟩⟩, ⟨⟨true,92759403⟩,⟨true,92285122⟩⟩,
        ⟨⟨false,10316019⟩,⟨false,10377504⟩⟩, ⟨⟨true,1162481⟩,⟨true,1154606⟩⟩,
        ⟨⟨false,129376⟩,⟨false,130397⟩⟩, ⟨⟨true,14661⟩,⟨true,14500⟩⟩,
        ⟨⟨false,1604⟩,⟨false,1670⟩⟩, ⟨⟨true,212⟩,⟨true,155⟩⟩], [
        ⟨⟨false,5425141043008⟩,⟨false,5431679766537⟩⟩,
        ⟨⟨true,603666364812⟩,⟨true,602480085121⟩⟩,
        ⟨⟨false,66997555162⟩,⟨false,67181350956⟩⟩, ⟨⟨true,7486582418⟩,⟨true,7460259841⟩⟩,
        ⟨⟨false,831803968⟩,⟨false,835400926⟩⟩, ⟨⟨true,93341625⟩,⟨true,92865093⟩⟩,
        ⟨⟨false,10381011⟩,⟨false,10442808⟩⟩, ⟨⟨true,1169814⟩,⟨true,1161899⟩⟩,
        ⟨⟨false,130195⟩,⟨false,131221⟩⟩, ⟨⟨true,14754⟩,⟨true,14590⟩⟩,
        ⟨⟨false,1616⟩,⟨false,1682⟩⟩, ⟨⟨true,212⟩,⟨true,155⟩⟩, ⟨⟨true,6⟩,⟨false,48⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8849315461732⟩,⟨false,8859472940043⟩⟩, [
        ⟨⟨false,8799823200111⟩,⟨false,8809992082250⟩⟩,
        ⟨⟨true,930367840240⟩,⟨true,928558628780⟩⟩,
        ⟨⟨false,98554424286⟩,⟨false,98825294791⟩⟩, ⟨⟨true,10556273645⟩,⟨true,10518870520⟩⟩,
        ⟨⟨false,1128687282⟩,⟨false,1133620536⟩⟩, ⟨⟨true,122354070⟩,⟨true,121721844⟩⟩,
        ⟨⟨false,13189497⟩,⟨false,13269026⟩⟩, ⟨⟨true,1445484⟩,⟨true,1435551⟩⟩,
        ⟨⟨false,156874⟩,⟨false,158157⟩⟩, ⟨⟨true,17411⟩,⟨true,17174⟩⟩,
        ⟨⟨false,1845⟩,⟨false,1963⟩⟩, ⟨⟨true,264⟩,⟨true,156⟩⟩], [
        ⟨⟨false,8849315461732⟩,⟨false,8859472940043⟩⟩,
        ⟨⟨true,935653442355⟩,⟨true,933841153922⟩⟩,
        ⟨⟨false,99121259699⟩,⟨false,99392925007⟩⟩, ⟨⟨true,10617541033⟩,⟨true,10580001642⟩⟩,
        ⟨⟨false,1135311483⟩,⟨false,1140265014⟩⟩, ⟨⟨true,123077900⟩,⟨true,122442855⟩⟩,
        ⟨⟨false,13268305⟩,⟨false,13348213⟩⟩, ⟨⟨true,1454176⟩,⟨true,1444197⟩⟩,
        ⟨⟨false,157826⟩,⟨false,159113⟩⟩, ⟨⟨true,17516⟩,⟨true,17277⟩⟩,
        ⟨⟨false,1859⟩,⟨false,1976⟩⟩, ⟨⟨true,264⟩,⟨true,156⟩⟩, ⟨⟨true,22⟩,⟨false,80⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10991707486322⟩,⟨false,11003811241780⟩⟩, [
        ⟨⟨false,10934922909083⟩,⟨false,10947043151253⟩⟩,
        ⟨⟨true,1106630899536⟩,⟨true,1104497764027⟩⟩,
        ⟨⟨false,113088664248⟩,⟨false,113400038468⟩⟩,
        ⟨⟨true,11764411821⟩,⟨true,11722493680⟩⟩, ⟨⟨false,1228603740⟩,⟨false,1234010078⟩⟩,
        ⟨⟨true,130715775⟩,⟨true,130035817⟩⟩, ⟨⟨false,13882880⟩,⟨false,13967128⟩⟩,
        ⟨⟨true,1503913⟩,⟨true,1493495⟩⟩, ⟨⟨false,161708⟩,⟨false,163077⟩⟩,
        ⟨⟨true,17847⟩,⟨true,17557⟩⟩, ⟨⟨false,1853⟩,⟨false,2022⟩⟩, ⟨⟨true,296⟩,⟨true,140⟩⟩], [
        ⟨⟨false,10991707486322⟩,⟨false,11003811241780⟩⟩,
        ⟨⟨true,1112520565041⟩,⟨true,1110384191534⟩⟩,
        ⟨⟨false,113705631823⟩,⟨false,114017863439⟩⟩,
        ⟨⟨true,11829860086⟩,⟨true,11787796302⟩⟩, ⟨⟨false,1235575853⟩,⟨false,1241003608⟩⟩,
        ⟨⟨true,131468809⟩,⟨true,130785913⟩⟩, ⟨⟨false,13964121⟩,⟨false,14048767⟩⟩,
        ⟨⟨true,1512809⟩,⟨true,1502348⟩⟩, ⟨⟨false,162676⟩,⟨false,164052⟩⟩,
        ⟨⟨true,17956⟩,⟨true,17662⟩⟩, ⟨⟨false,1867⟩,⟨false,2035⟩⟩, ⟨⟨true,296⟩,⟨true,140⟩⟩,
        ⟨⟨true,38⟩,⟨false,112⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12320448149698⟩,⟨false,12333561969443⟩⟩, [
        ⟨⟨false,12260581745090⟩,⟨false,12273715324299⟩⟩,
        ⟨⟨true,1196878384970⟩,⟨true,1194580179814⟩⟩,
        ⟨⟨false,119232811551⟩,⟨false,119562167857⟩⟩,
        ⟨⟨true,12186707048⟩,⟨true,12143086520⟩⟩, ⟨⟨false,1257497240⟩,⟨false,1263053720⟩⟩,
        ⟨⟨true,132720212⟩,⟨true,132027537⟩⟩, ⟨⟨false,14020619⟩,⟨false,14105943⟩⟩,
        ⟨⟨true,1513574⟩,⟨true,1503031⟩⟩, ⟨⟨false,162347⟩,⟨false,163772⟩⟩,
        ⟨⟨true,17920⟩,⟨true,17577⟩⟩, ⟨⟨false,1837⟩,⟨false,2054⟩⟩, ⟨⟨true,328⟩,⟨true,124⟩⟩], [
        ⟨⟨false,12320448149698⟩,⟨false,12333561969443⟩⟩,
        ⟨⟨true,1202979028435⟩,⟨true,1200677572605⟩⟩,
        ⟨⟨false,119864271922⟩,⟨false,120194503127⟩⟩,
        ⟨⟨true,12253156739⟩,⟨true,12209388188⟩⟩, ⟨⟨false,1264538452⟩,⟨false,1270116595⟩⟩,
        ⟨⟨true,133478065⟩,⟨true,132782429⟩⟩, ⟨⟨false,14102192⟩,⟨false,14187920⟩⟩,
        ⟨⟨true,1522495⟩,⟨true,1511911⟩⟩, ⟨⟨false,163318⟩,⟨false,164748⟩⟩,
        ⟨⟨true,18029⟩,⟨true,17683⟩⟩, ⟨⟨false,1851⟩,⟨false,2067⟩⟩, ⟨⟨true,328⟩,⟨true,124⟩⟩,
        ⟨⟨true,54⟩,⟨false,144⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13137368521122⟩,⟨false,13150982251746⟩⟩, [
        ⟨⟨false,13076327470875⟩,⟨false,13089962771114⟩⟩,
        ⟨⟨true,1240537549084⟩,⟨true,1238156467161⟩⟩,
        ⟨⟨false,121574786468⟩,⟨false,121911704394⟩⟩,
        ⟨⟨true,12313898898⟩,⟨true,12269696437⟩⟩, ⟨⟨false,1264380732⟩,⟨false,1269978574⟩⟩,
        ⟨⟨true,133099304⟩,⟨true,132403790⟩⟩, ⟨⟨false,14041276⟩,⟨false,14126818⟩⟩,
        ⟨⟨true,1514751⟩,⟨true,1504149⟩⟩, ⟨⟨false,162385⟩,⟨false,163860⟩⟩,
        ⟨⟨true,17952⟩,⟨true,17561⟩⟩, ⟨⟨false,1821⟩,⟨false,2086⟩⟩, ⟨⟨true,360⟩,⟨true,108⟩⟩], [
        ⟨⟨false,13137368521122⟩,⟨false,13150982251746⟩⟩,
        ⟨⟨true,1246701684791⟩,⟨true,1244317362799⟩⟩,
        ⟨⟨false,122209699360⟩,⟨false,122547496484⟩⟩,
        ⟨⟨true,12380537823⟩,⟨true,12336186829⟩⟩, ⟨⟨false,1271432313⟩,⟨false,1277051864⟩⟩,
        ⟨⟨true,133857733⟩,⟨true,133159257⟩⟩, ⟨⟨false,14122881⟩,⟨false,14208827⟩⟩,
        ⟨⟨true,1523674⟩,⟨true,1513031⟩⟩, ⟨⟨false,163356⟩,⟨false,164836⟩⟩,
        ⟨⟨true,18061⟩,⟨true,17667⟩⟩, ⟨⟨false,1835⟩,⟨false,2099⟩⟩, ⟨⟨true,360⟩,⟨true,108⟩⟩,
        ⟨⟨true,70⟩,⟨false,176⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13635240223052⟩,⟨false,13649084865016⟩⟩, [
        ⟨⟨false,13573818986279⟩,⟨false,13587686054428⟩⟩,
        ⟨⟨true,1259882283309⟩,⟨true,1257459936262⟩⟩,
        ⟨⟨false,122332531945⟩,⟨false,122672387384⟩⟩,
        ⟨⟨true,12344143273⟩,⟨true,12299769873⟩⟩, ⟨⟨false,1265586607⟩,⟨false,1271193600⟩⟩,
        ⟨⟨true,133148601⟩,⟨true,132452588⟩⟩, ⟨⟨false,14043247⟩,⟨false,14128857⟩⟩,
        ⟨⟨true,1514858⟩,⟨true,1504207⟩⟩, ⟨⟨false,162369⟩,⟨false,163892⟩⟩,
        ⟨⟨true,17984⟩,⟨true,17545⟩⟩, ⟨⟨false,1805⟩,⟨false,2118⟩⟩, ⟨⟨true,392⟩,⟨true,92⟩⟩], [
        ⟨⟨false,13635240223052⟩,⟨false,13649084865016⟩⟩,
        ⟨⟨true,1266061501395⟩,⟨true,1263635920607⟩⟩,
        ⟨⟨false,122968049863⟩,⟨false,123308785393⟩⟩,
        ⟨⟨true,12410806776⟩,⟨true,12366284756⟩⟩, ⟨⟨false,1272639190⟩,⟨false,1278267893⟩⟩,
        ⟨⟨true,133907072⟩,⟨true,133208099⟩⟩, ⟨⟨false,14124855⟩,⟨false,14210868⟩⟩,
        ⟨⟨true,1523781⟩,⟨true,1513089⟩⟩, ⟨⟨false,163340⟩,⟨false,164868⟩⟩,
        ⟨⟨true,18093⟩,⟨true,17651⟩⟩, ⟨⟨false,1819⟩,⟨false,2131⟩⟩, ⟨⟨true,392⟩,⟨true,92⟩⟩,
        ⟨⟨true,86⟩,⟨false,208⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13936023283462⟩,⟨false,13949962888725⟩⟩, [
        ⟨⟨false,13874511621612⟩,⟨false,13888473975390⟩⟩,
        ⟨⟨true,1267149971699⟩,⟨true,1264706997428⟩⟩,
        ⟨⟨false,122512535011⟩,⟨false,122853379882⟩⟩,
        ⟨⟨true,12348772871⟩,⟨true,12304361471⟩⟩, ⟨⟨false,1265706438⟩,⟨false,1271314804⟩⟩,
        ⟨⟨true,133151854⟩,⟨true,132455758⟩⟩, ⟨⟨false,14043309⟩,⟨false,14128969⟩⟩,
        ⟨⟨true,1514890⟩,⟨true,1504191⟩⟩, ⟨⟨false,162353⟩,⟨false,163924⟩⟩,
        ⟨⟨true,18016⟩,⟨true,17529⟩⟩, ⟨⟨false,1789⟩,⟨false,2150⟩⟩, ⟨⟨true,424⟩,⟨true,76⟩⟩], [
        ⟨⟨false,13936023283462⟩,⟨false,13949962888725⟩⟩,
        ⟨⟨true,1273331494718⟩,⟨true,1270885288218⟩⟩,
        ⟨⟨false,123148113125⟩,⟨false,123489838233⟩⟩,
        ⟨⟨true,12415437987⟩,⟨true,12370877957⟩⟩, ⟨⟨false,1272759062⟩,⟨false,1278389140⟩⟩,
        ⟨⟨true,133910327⟩,⟨true,133211270⟩⟩, ⟨⟨false,14124917⟩,⟨false,14210980⟩⟩,
        ⟨⟨true,1523813⟩,⟨true,1513073⟩⟩, ⟨⟨false,163324⟩,⟨false,164900⟩⟩,
        ⟨⟨true,18125⟩,⟨true,17635⟩⟩, ⟨⟨false,1803⟩,⟨false,2163⟩⟩, ⟨⟨true,424⟩,⟨true,76⟩⟩,
        ⟨⟨true,102⟩,⟨false,240⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14116153893150⟩,⟨false,14130123709169⟩⟩, [
        ⟨⟨false,14054632705490⟩,⟨false,14068625335934⟩⟩,
        ⟨⟨true,1268838932743⟩,⟨true,1266385406430⟩⟩,
        ⟨⟨false,122531407951⟩,⟨false,122872476879⟩⟩,
        ⟨⟨true,12349010608⟩,⟨true,12304595045⟩⟩, ⟨⟨false,1265709474⟩,⟨false,1271317951⟩⟩,
        ⟨⟨true,133151923⟩,⟨true,132455779⟩⟩, ⟨⟨false,14043293⟩,⟨false,14129001⟩⟩,
        ⟨⟨true,1514922⟩,⟨true,1504175⟩⟩, ⟨⟨false,162337⟩,⟨false,163956⟩⟩,
        ⟨⟨true,18048⟩,⟨true,17513⟩⟩, ⟨⟨false,1773⟩,⟨false,2182⟩⟩, ⟨⟨true,456⟩,⟨true,60⟩⟩], [
        ⟨⟨false,14116153893150⟩,⟨false,14130123709169⟩⟩,
        ⟨⟨true,1275020573598⟩,⟨true,1272563815050⟩⟩,
        ⟨⟨false,123166987602⟩,⟨false,123508936786⟩⟩,
        ⟨⟨true,12415675746⟩,⟨true,12371111552⟩⟩, ⟨⟨false,1272762098⟩,⟨false,1278392287⟩⟩,
        ⟨⟨true,133910396⟩,⟨true,133211291⟩⟩, ⟨⟨false,14124901⟩,⟨false,14211012⟩⟩,
        ⟨⟨true,1523845⟩,⟨true,1513057⟩⟩, ⟨⟨false,163308⟩,⟨false,164932⟩⟩,
        ⟨⟨true,18157⟩,⟨true,17619⟩⟩, ⟨⟨false,1787⟩,⟨false,2195⟩⟩, ⟨⟨true,456⟩,⟨true,60⟩⟩,
        ⟨⟨true,118⟩,⟨false,272⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14223081484465⟩,⟨false,14237068234819⟩⟩, [
        ⟨⟨false,14161557679624⟩,⟨false,14175567271284⟩⟩,
        ⟨⟨true,1268251646286⟩,⟨true,1265792057800⟩⟩,
        ⟨⟨false,122536578004⟩,⟨false,122877721562⟩⟩,
        ⟨⟨true,12348959352⟩,⟨true,12304542701⟩⟩, ⟨⟨false,1265710002⟩,⟨false,1271318537⟩⟩,
        ⟨⟨true,133151936⟩,⟨true,132455744⟩⟩, ⟨⟨false,14043277⟩,⟨false,14129033⟩⟩,
        ⟨⟨true,1514939⟩,⟨true,1504144⟩⟩, ⟨⟨false,162321⟩,⟨false,163988⟩⟩,
        ⟨⟨true,18065⟩,⟨true,17482⟩⟩, ⟨⟨false,1757⟩,⟨false,2214⟩⟩, ⟨⟨true,473⟩,⟨true,29⟩⟩], [
        ⟨⟨false,14223081484465⟩,⟨false,14237068234819⟩⟩,
        ⟨⟨true,1274433261124⟩,⟨true,1271970440637⟩⟩,
        ⟨⟨false,123172157932⟩,⟨false,123514181747⟩⟩,
        ⟨⟨true,12415624489⟩,⟨true,12371059203⟩⟩, ⟨⟨false,1272762626⟩,⟨false,1278392873⟩⟩,
        ⟨⟨true,133910409⟩,⟨true,133211256⟩⟩, ⟨⟨false,14124885⟩,⟨false,14211044⟩⟩,
        ⟨⟨true,1523862⟩,⟨true,1513026⟩⟩, ⟨⟨false,163292⟩,⟨false,164964⟩⟩,
        ⟨⟨true,18174⟩,⟨true,17588⟩⟩, ⟨⟨false,1771⟩,⟨false,2227⟩⟩, ⟨⟨true,473⟩,⟨true,29⟩⟩,
        ⟨⟨true,134⟩,⟨false,304⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14285996435519⟩,⟨false,14300003112502⟩⟩, [
        ⟨⟨false,14224458835334⟩,⟨false,14238488423283⟩⟩,
        ⟨⟨true,1266965908690⟩,⟨true,1264502308220⟩⟩,
        ⟨⟨false,122564019002⟩,⟨false,122905315617⟩⟩,
        ⟨⟨true,12348350255⟩,⟨true,12303928555⟩⟩, ⟨⟨false,1265723981⟩,⟨false,1271332704⟩⟩,
        ⟨⟨true,133151630⟩,⟨true,132455386⟩⟩, ⟨⟨false,14043264⟩,⟨false,14129068⟩⟩,
        ⟨⟨true,1514955⟩,⟨true,1504112⟩⟩, ⟨⟨false,162305⟩,⟨false,164020⟩⟩,
        ⟨⟨true,18081⟩,⟨true,17450⟩⟩, ⟨⟨false,1741⟩,⟨false,2246⟩⟩, ⟨⟨true,489⟩,⟨false,3⟩⟩], [
        ⟨⟨false,14285996435519⟩,⟨false,14300003112502⟩⟩,
        ⟨⟨true,1273147217276⟩,⟨true,1270680385610⟩⟩,
        ⟨⟨false,123199605964⟩,⟨false,123541782840⟩⟩,
        ⟨⟨true,12415015227⟩,⟨true,12370444890⟩⟩, ⟨⟨false,1272776608⟩,⟨false,1278407045⟩⟩,
        ⟨⟨true,133910103⟩,⟨true,133210898⟩⟩, ⟨⟨false,14124872⟩,⟨false,14211079⟩⟩,
        ⟨⟨true,1523878⟩,⟨true,1512994⟩⟩, ⟨⟨false,163276⟩,⟨false,164996⟩⟩,
        ⟨⟨true,18190⟩,⟨true,17556⟩⟩, ⟨⟨false,1755⟩,⟨false,2259⟩⟩, ⟨⟨true,489⟩,⟨false,3⟩⟩,
        ⟨⟨true,150⟩,⟨false,336⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14322692135971⟩,⟨false,14336716412903⟩⟩, [
        ⟨⟨false,14261131038786⟩,⟨false,14275178297336⟩⟩,
        ⟨⟨true,1265665148536⟩,⟨true,1263198775826⟩⟩,
        ⟨⟨false,122610837164⟩,⟨false,122952312447⟩⟩,
        ⟨⟨true,12346640687⟩,⟨true,12302209748⟩⟩, ⟨⟨false,1265787252⟩,⟨false,1271396460⟩⟩,
        ⟨⟨true,133149281⟩,⟨true,132452967⟩⟩, ⟨⟨false,14043331⟩,⟨false,14129183⟩⟩,
        ⟨⟨true,1514971⟩,⟨true,1504080⟩⟩, ⟨⟨false,162289⟩,⟨false,164052⟩⟩,
        ⟨⟨true,18097⟩,⟨true,17418⟩⟩, ⟨⟨false,1725⟩,⟨false,2278⟩⟩, ⟨⟨true,505⟩,⟨false,35⟩⟩], [
        ⟨⟨false,14322692135971⟩,⟨false,14336716412903⟩⟩,
        ⟨⟨true,1271845599195⟩,⟨true,1269375996366⟩⟩,
        ⟨⟨false,123246455893⟩,⟨false,123588811442⟩⟩,
        ⟨⟨true,12413304466⟩,⟨true,12368724889⟩⟩, ⟨⟨false,1272839926⟩,⟨false,1278470846⟩⟩,
        ⟨⟨true,133907752⟩,⟨true,133208478⟩⟩, ⟨⟨false,14124939⟩,⟨false,14211194⟩⟩,
        ⟨⟨true,1523894⟩,⟨true,1512962⟩⟩, ⟨⟨false,163260⟩,⟨false,165028⟩⟩,
        ⟨⟨true,18206⟩,⟨true,17524⟩⟩, ⟨⟨false,1739⟩,⟨false,2291⟩⟩, ⟨⟨true,505⟩,⟨false,35⟩⟩,
        ⟨⟨true,166⟩,⟨false,368⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14343908635850⟩,⟨false,14357946641158⟩⟩, [
        ⟨⟨false,14282320149025⟩,⟨false,14296381190683⟩⟩,
        ⟨⟨true,1264593407118⟩,⟨true,1262125076090⟩⟩,
        ⟨⟨false,122665440050⟩,⟨false,123007086077⟩⟩,
        ⟨⟨true,12343838410⟩,⟨true,12299395218⟩⟩, ⟨⟨false,1265932085⟩,⟨false,1271542141⟩⟩,
        ⟨⟨true,133141766⟩,⟨true,132445350⟩⟩, ⟨⟨false,14043701⟩,⟨false,14129605⟩⟩,
        ⟨⟨true,1514975⟩,⟨true,1504035⟩⟩, ⟨⟨false,162273⟩,⟨false,164084⟩⟩,
        ⟨⟨true,18113⟩,⟨true,17386⟩⟩, ⟨⟨false,1709⟩,⟨false,2310⟩⟩, ⟨⟨true,521⟩,⟨false,67⟩⟩], [
        ⟨⟨false,14343908635850⟩,⟨false,14357946641158⟩⟩,
        ⟨⟨true,1270772452168⟩,⟨true,1268300891950⟩⟩,
        ⟨⟨false,123301131435⟩,⟨false,123643657772⟩⟩,
        ⟨⟨true,12410498408⟩,⟨true,12365906571⟩⟩, ⟨⟨false,1272984959⟩,⟨false,1278616726⟩⟩,
        ⟨⟨true,133900222⟩,⟨true,133200853⟩⟩, ⟨⟨false,14125310⟩,⟨false,14211616⟩⟩,
        ⟨⟨true,1523898⟩,⟨true,1512917⟩⟩, ⟨⟨false,163244⟩,⟨false,165060⟩⟩,
        ⟨⟨true,18222⟩,⟨true,17492⟩⟩, ⟨⟨false,1723⟩,⟨false,2323⟩⟩, ⟨⟨true,521⟩,⟨false,67⟩⟩,
        ⟨⟨true,182⟩,⟨false,400⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14356068522692⟩,⟨false,14370116487589⟩⟩, [
        ⟨⟨false,14294453596208⟩,⟨false,14308524633223⟩⟩,
        ⟨⟨true,1263795406380⟩,⟨true,1261325662697⟩⟩,
        ⟨⟨false,122718150992⟩,⟨false,123059945438⟩⟩,
        ⟨⟨true,12340341396⟩,⟨true,12295884695⟩⟩, ⟨⟨false,1266165088⟩,⟨false,1271776311⟩⟩,
        ⟨⟨true,133126195⟩,⟨true,132429638⟩⟩, ⟨⟨false,14044724⟩,⟨false,14130687⟩⟩,
        ⟨⟨true,1514928⟩,⟨true,1503940⟩⟩, ⟨⟨false,162257⟩,⟨false,164116⟩⟩,
        ⟨⟨true,18129⟩,⟨true,17354⟩⟩, ⟨⟨false,1693⟩,⟨false,2342⟩⟩, ⟨⟨true,537⟩,⟨false,99⟩⟩], [
        ⟨⟨false,14356068522692⟩,⟨false,14370116487589⟩⟩,
        ⟨⟨true,1269972697292⟩,⟨true,1267499725019⟩⟩,
        ⟨⟨false,123353959261⟩,⟨false,123696634100⟩⟩,
        ⟨⟨true,12406993569⟩,⟨true,12362388209⟩⟩, ⟨⟨false,1273218488⟩,⟨false,1278851425⟩⟩,
        ⟨⟨true,133884615⟩,⟨true,133185108⟩⟩, ⟨⟨false,14126335⟩,⟨false,14212698⟩⟩,
        ⟨⟨true,1523851⟩,⟨true,1512822⟩⟩, ⟨⟨false,163228⟩,⟨false,165092⟩⟩,
        ⟨⟨true,18238⟩,⟨true,17460⟩⟩, ⟨⟨false,1707⟩,⟨false,2355⟩⟩, ⟨⟨true,537⟩,⟨false,99⟩⟩,
        ⟨⟨true,198⟩,⟨false,432⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14362977003623⟩,⟨false,14377031846582⟩⟩, [
        ⟨⟨false,14301339324796⟩,⟨false,14315417259731⟩⟩,
        ⟨⟨true,1263237414087⟩,⟨true,1260766656436⟩⟩,
        ⟨⟨false,122763499271⟩,⟨false,123105415306⟩⟩,
        ⟨⟨true,12336645242⟩,⟨true,12292175253⟩⟩, ⟨⟨false,1266467219⟩,⟨false,1272079821⟩⟩,
        ⟨⟨true,133101449⟩,⟨true,132404711⟩⟩, ⟨⟨false,14046737⟩,⟨false,14132762⟩⟩,
        ⟨⟨true,1514783⟩,⟨true,1503747⟩⟩, ⟨⟨false,162246⟩,⟨false,164153⟩⟩,
        ⟨⟨true,18145⟩,⟨true,17322⟩⟩, ⟨⟨false,1677⟩,⟨false,2374⟩⟩, ⟨⟨true,553⟩,⟨false,131⟩⟩], [
        ⟨⟨false,14362977003623⟩,⟨false,14377031846582⟩⟩,
        ⟨⟨true,1269412850480⟩,⟨true,1266938864267⟩⟩,
        ⟨⟨false,123399459135⟩,⟨false,123742255702⟩⟩,
        ⟨⟨true,12403284987⟩,⟨true,12358666314⟩⟩, ⟨⟨false,1273521637⟩,⟨false,1279155957⟩⟩,
        ⟨⟨true,133859782⟩,⟨true,133160095⟩⟩, ⟨⟨false,14128354⟩,⟨false,14214778⟩⟩,
        ⟨⟨true,1523706⟩,⟨true,1512629⟩⟩, ⟨⟨false,163217⟩,⟨false,165129⟩⟩,
        ⟨⟨true,18254⟩,⟨true,17428⟩⟩, ⟨⟨false,1691⟩,⟨false,2387⟩⟩, ⟨⟨true,553⟩,⟨false,131⟩⟩,
        ⟨⟨true,214⟩,⟨false,464⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14366867749148⟩,⟨false,14380927170340⟩⟩, [
        ⟨⟨false,14305211974908⟩,⟨false,14319294496880⟩⟩,
        ⟨⟨true,1262864161891⟩,⟨true,1260392690283⟩⟩,
        ⟨⟨false,122799548488⟩,⟨false,123141560385⟩⟩,
        ⟨⟨true,12333156407⟩,⟨true,12288674296⟩⟩, ⟨⟨false,1266805562⟩,⟨false,1272419638⟩⟩,
        ⟨⟨true,133068588⟩,⟨true,132371637⟩⟩, ⟨⟨false,14049915⟩,⟨false,14136008⟩⟩,
        ⟨⟨true,1514494⟩,⟨true,1503410⟩⟩, ⟨⟨false,162253⟩,⟨false,164208⟩⟩,
        ⟨⟨true,18161⟩,⟨true,17290⟩⟩, ⟨⟨false,1661⟩,⟨false,2406⟩⟩, ⟨⟨true,569⟩,⟨false,163⟩⟩], [
        ⟨⟨false,14366867749148⟩,⟨false,14380927170340⟩⟩,
        ⟨⟨true,1269037846950⟩,⟨true,1266563146305⟩⟩,
        ⟨⟨false,123435678206⟩,⟨false,123778570812⟩⟩,
        ⟨⟨true,12399779646⟩,⟨true,12355148820⟩⟩, ⟨⟨false,1273861588⟩,⟨false,1279497387⟩⟩,
        ⟨⟨true,133826764⟩,⟨true,133126864⟩⟩, ⟨⟨false,14131548⟩,⟨false,14218040⟩⟩,
        ⟨⟨true,1523417⟩,⟨true,1512288⟩⟩, ⟨⟨false,163224⟩,⟨false,165184⟩⟩,
        ⟨⟨true,18270⟩,⟨true,17396⟩⟩, ⟨⟨false,1675⟩,⟨false,2419⟩⟩, ⟨⟨true,569⟩,⟨false,163⟩⟩,
        ⟨⟨true,230⟩,⟨false,496⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14369039851685⟩,⟨false,14383102232054⟩⟩, [
        ⟨⟨false,14307370503269⟩,⟨false,14321455986492⟩⟩,
        ⟨⟨true,1262622828639⟩,⟨true,1260150865212⟩⟩,
        ⟨⟨false,122826572607⟩,⟨false,123168657939⟩⟩,
        ⟨⟨true,12330125610⟩,⟨true,12285633074⟩⟩, ⟨⟨false,1267145987⟩,⟨false,1272761513⟩⟩,
        ⟨⟨true,133030307⟩,⟨true,132333128⟩⟩, ⟨⟨false,14054207⟩,⟨false,14140370⟩⟩,
        ⟨⟨true,1514031⟩,⟨true,1502896⟩⟩, ⟨⟨false,162284⟩,⟨false,164287⟩⟩,
        ⟨⟨true,18177⟩,⟨true,17258⟩⟩, ⟨⟨false,1645⟩,⟨false,2438⟩⟩, ⟨⟨true,585⟩,⟨false,195⟩⟩], [
        ⟨⟨false,14369039851685⟩,⟨false,14383102232054⟩⟩,
        ⟨⟨true,1268794991297⟩,⟨true,1266319798010⟩⟩,
        ⟨⟨false,123462873338⟩,⟨false,123805839585⟩⟩,
        ⟨⟨true,12396729610⟩,⟨true,12352088321⟩⟩, ⟨⟨false,1274204180⟩,⟨false,1279841436⟩⟩,
        ⟨⟨true,133788241⟩,⟨true,133088105⟩⟩, ⟨⟨false,14135869⟩,⟨false,14222432⟩⟩,
        ⟨⟨true,1522951⟩,⟨true,1511770⟩⟩, ⟨⟨false,163255⟩,⟨false,165263⟩⟩,
        ⟨⟨true,18286⟩,⟨true,17364⟩⟩, ⟨⟨false,1659⟩,⟨false,2451⟩⟩, ⟨⟨true,585⟩,⟨false,195⟩⟩,
        ⟨⟨true,246⟩,⟨false,528⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,166890157788⟩,⟨true,157073089682⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,166890157788⟩,⟨true,157073089682⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z47B1
