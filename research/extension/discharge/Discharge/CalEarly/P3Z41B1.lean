import Discharge.CalEarly.P3Z41D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z41B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z41D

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

private def midA : Iv := ⟨⟨false,22503554300466⟩,⟨false,22505592094616⟩⟩
private def halfA : Iv := ⟨⟨false,4009475818949⟩,⟨false,4009538991695⟩⟩
private def midB : Iv := ⟨⟨false,30642542673915⟩,⟨false,30643593157364⟩⟩
private def halfB : Iv := ⟨⟨false,4128462071052⟩,⟨false,4129512554501⟩⟩
private def midDiff : Iv := ⟨⟨true,8138988373451⟩,⟨true,8138001062745⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4136023840340⟩,⟨true,4135971441124⟩⟩,
    ⟨⟨false,131966040609⟩,⟨false,131966962846⟩⟩, ⟨⟨false,1171667372⟩,⟨false,1171758190⟩⟩,
    ⟨⟨true,13623205⟩,⟨true,13623081⟩⟩, ⟨⟨true,1040113⟩,⟨true,1040022⟩⟩,
    ⟨⟨false,10959⟩,⟨false,10963⟩⟩, ⟨⟨false,1345⟩,⟨false,1348⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4135970320932⟩,⟨false,4136024996441⟩⟩,
    ⟨⟨false,131278190077⟩,⟨false,131314186885⟩⟩, ⟨⟨false,1445780837⟩,⟨false,1446448890⟩⟩,
    ⟨⟨true,12240036⟩,⟨true,12227598⟩⟩, ⟨⟨true,1288373⟩,⟨true,1287121⟩⟩,
    ⟨⟨false,5338⟩,⟨false,5360⟩⟩, ⟨⟨false,1962⟩,⟨false,1970⟩⟩, ⟨⟨false,21⟩,⟨false,25⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1793392778073⟩,⟨false,1793980523562⟩⟩, [
        ⟨⟨false,1782139655968⟩,⟨false,1782732714243⟩⟩,
        ⟨⟨true,199890642890⟩,⟨true,199732361840⟩⟩,
        ⟨⟨false,22415685289⟩,⟨false,22443981686⟩⟩, ⟨⟨true,2523502137⟩,⟨true,2519112502⟩⟩,
        ⟨⟨false,283484431⟩,⟨false,284117508⟩⟩, ⟨⟨true,32031431⟩,⟨true,31944062⟩⟩,
        ⟨⟨false,3604303⟩,⟨false,3616036⟩⟩, ⟨⟨true,408764⟩,⟨true,407195⟩⟩,
        ⟨⟨false,46050⟩,⟨false,46280⟩⟩, ⟨⟨true,5266⟩,⟨true,5195⟩⟩,
        ⟨⟨false,567⟩,⟨false,621⟩⟩, ⟨⟨true,92⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1793392778073⟩,⟨false,1793980523562⟩⟩,
        ⟨⟨true,201155308434⟩,⟨true,200997016774⟩⟩,
        ⟨⟨false,22558002427⟩,⟨false,22586369845⟩⟩, ⟨⟨true,2539555128⟩,⟨true,2535149453⟩⟩,
        ⟨⟨false,285293932⟩,⟨false,285929744⟩⟩, ⟨⟨true,32236284⟩,⟨true,32148496⟩⟩,
        ⟨⟨false,3627431⟩,⟨false,3639222⟩⟩, ⟨⟨true,411391⟩,⟨true,409814⟩⟩,
        ⟨⟨false,46344⟩,⟨false,46575⟩⟩, ⟨⟨true,5302⟩,⟨true,5229⟩⟩,
        ⟨⟨false,573⟩,⟨false,624⟩⟩, ⟨⟨true,93⟩,⟨true,42⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3102481772198⟩,⟨false,3103448884561⟩⟩, [
        ⟨⟨false,3084996075222⟩,⟨false,3085972380639⟩⟩,
        ⟨⟨true,327099961892⟩,⟨true,326837229946⟩⟩,
        ⟨⟨false,34838578007⟩,⟨false,34883803236⟩⟩, ⟨⟨true,3742216074⟩,⟨true,3735494468⟩⟩,
        ⟨⟨false,402799152⟩,⟨false,403728770⟩⟩, ⟨⟨true,43791619⟩,⟨true,43668259⟩⟩,
        ⟨⟨false,4758341⟩,⟨false,4774333⟩⟩, ⟨⟨true,523058⟩,⟨true,520968⟩⟩,
        ⟨⟨false,57268⟩,⟨false,57595⟩⟩, ⟨⟨true,6408⟩,⟨true,6283⟩⟩,
        ⟨⟨false,655⟩,⟨false,758⟩⟩, ⟨⟨true,128⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3102481772198⟩,⟨false,3103448884561⟩⟩,
        ⟨⟨true,328974850788⟩,⟨true,328712149318⟩⟩,
        ⟨⟨false,35040756358⟩,⟨false,35086082610⟩⟩, ⟨⟨true,3764157617⟩,⟨true,3757413601⟩⟩,
        ⟨⟨false,405187660⟩,⟨false,406120985⟩⟩, ⟨⟨true,44053693⟩,⟨true,43929788⟩⟩,
        ⟨⟨false,4787106⟩,⟨false,4803175⟩⟩, ⟨⟨true,526245⟩,⟨true,524146⟩⟩,
        ⟨⟨false,57618⟩,⟨false,57943⟩⟩, ⟨⟨true,6449⟩,⟨true,6322⟩⟩,
        ⟨⟨false,661⟩,⟨false,761⟩⟩, ⟨⟨true,129⟩,⟨true,29⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4050149074936⟩,⟨false,4051354911923⟩⟩, [
        ⟨⟨false,4029394699298⟩,⟨false,4030612384740⟩⟩,
        ⟨⟨true,405528328141⟩,⟨true,405196984763⟩⟩,
        ⟨⟨false,41356956265⟩,⟨false,41412048453⟩⟩, ⟨⟨true,4286996222⟩,⟨true,4279094918⟩⟩,
        ⟨⟨false,448245155⟩,⟨false,449304097⟩⟩, ⟨⟨true,47613724⟩,⟨true,47476857⟩⟩,
        ⟨⟨false,5078266⟩,⟨false,5095649⟩⟩, ⟨⟨true,550147⟩,⟨true,547891⟩⟩,
        ⟨⟨false,59519⟩,⟨false,59906⟩⟩, ⟨⟨true,6626⟩,⟨true,6450⟩⟩,
        ⟨⟨false,647⟩,⟨false,799⟩⟩, ⟨⟨true,160⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4050149074936⟩,⟨false,4051354911923⟩⟩,
        ⟨⟨true,407675768547⟩,⟨true,407344497636⟩⟩,
        ⟨⟨false,41581924102⟩,⟨false,41637129217⟩⟩, ⟨⟨true,4310849978⟩,⟨true,4302923943⟩⟩,
        ⟨⟨false,450794101⟩,⟨false,451857062⟩⟩, ⟨⟨true,47889341⟩,⟨true,47751894⟩⟩,
        ⟨⟨false,5108169⟩,⟨false,5125637⟩⟩, ⟨⟨true,553431⟩,⟨true,551165⟩⟩,
        ⟨⟨false,59876⟩,⟨false,60260⟩⟩, ⟨⟨true,6667⟩,⟨true,6491⟩⟩,
        ⟨⟨false,653⟩,⟨false,802⟩⟩, ⟨⟨true,161⟩,⟨true,13⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4730504089871⟩,⟨false,4731855568805⟩⟩, [
        ⟨⟨false,4708155522515⟩,⟨false,4709520550872⟩⟩,
        ⟨⟨true,451945211195⟩,⟨true,451568874378⟩⟩,
        ⟨⟨false,44537067282⟩,⟨false,44597722778⟩⟩, ⟨⟨true,4506456802⟩,⟨true,4497996246⟩⟩,
        ⟨⟨false,463368074⟩,⟨false,464478258⟩⟩, ⟨⟨true,48666674⟩,⟨true,48525324⟩⟩,
        ⟨⟨false,5151193⟩,⟨false,5168982⟩⟩, ⟨⟨true,555291⟩,⟨true,552960⟩⟩,
        ⟨⟨false,59851⟩,⟨false,60289⟩⟩, ⟨⟨true,6675⟩,⟨true,6451⟩⟩,
        ⟨⟨false,631⟩,⟨false,831⟩⟩, ⟨⟨true,192⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4730504089871⟩,⟨false,4731855568805⟩⟩,
        ⟨⟨true,454202359342⟩,⟨true,453826123220⟩⟩,
        ⟨⟨false,44769616342⟩,⟨false,44830389143⟩⟩, ⟨⟨true,4530836926⟩,⟨true,4522350885⟩⟩,
        ⟨⟨false,465953586⟩,⟨false,467067876⟩⟩, ⟨⟨true,48944854⟩,⟨true,48802917⟩⟩,
        ⟨⟨false,5181275⟩,⟨false,5199149⟩⟩, ⟨⟨true,558588⟩,⟨true,556247⟩⟩,
        ⟨⟨false,60209⟩,⟨false,60645⟩⟩, ⟨⟨true,6716⟩,⟨true,6492⟩⟩,
        ⟨⟨false,637⟩,⟨false,834⟩⟩, ⟨⟨true,193⟩,⟨false,3⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5214908683131⟩,⟨false,5216345550169⟩⟩, [
        ⟨⟨false,5191859315253⟩,⟨false,5193310738085⟩⟩,
        ⟨⟨true,477898753877⟩,⟨true,477492890355⟩⟩,
        ⟨⟨false,45935129112⟩,⟨false,45998775371⟩⟩, ⟨⟨true,4582551557⟩,⟨true,4573849794⟩⟩,
        ⟨⟨false,467507669⟩,⟨false,468635524⟩⟩, ⟨⟨true,48895094⟩,⟨true,48752489⟩⟩,
        ⟨⟨false,5163711⟩,⟨false,5181615⟩⟩, ⟨⟨true,556015⟩,⟨true,553630⟩⟩,
        ⟨⟨false,59866⟩,⟨false,60352⟩⟩, ⟨⟨true,6707⟩,⟨true,6435⟩⟩,
        ⟨⟨false,615⟩,⟨false,863⟩⟩, ⟨⟨true,224⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5214908683131⟩,⟨false,5216345550169⟩⟩,
        ⟨⟨true,480193910252⟩,⟨true,479788162033⟩⟩,
        ⟨⟨false,46169753223⟩,⟨false,46233518253⟩⟩, ⟨⟨true,4607045773⟩,⟨true,4598318311⟩⟩,
        ⟨⟨false,470099466⟩,⟨false,471231445⟩⟩, ⟨⟨true,49173624⟩,⟨true,49030430⟩⟩,
        ⟨⟨false,5193810⟩,⟨false,5211800⟩⟩, ⟨⟨true,559312⟩,⟨true,556919⟩⟩,
        ⟨⟨false,60224⟩,⟨false,60708⟩⟩, ⟨⟨true,6748⟩,⟨true,6476⟩⟩,
        ⟨⟨false,621⟩,⟨false,866⟩⟩, ⟨⟨true,225⟩,⟨false,19⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5556946308436⟩,⟨false,5558430557188⟩⟩, [
        ⟨⟨false,5533635809945⟩,⟨false,5535135147431⟩⟩,
        ⟨⟨true,491180047114⟩,⟨true,490754730047⟩⟩,
        ⟨⟨false,46455904182⟩,⟨false,46521040530⟩⟩, ⟨⟨true,4603324762⟩,⟨true,4594533546⟩⟩,
        ⟨⟨false,468337969⟩,⟨false,469470717⟩⟩, ⟨⟨true,48929025⟩,⟨true,48786136⟩⟩,
        ⟨⟨false,5165065⟩,⟨false,5183028⟩⟩, ⟨⟨true,556096⟩,⟨true,553662⟩⟩,
        ⟨⟨false,59850⟩,⟨false,60384⟩⟩, ⟨⟨true,6739⟩,⟨true,6419⟩⟩,
        ⟨⟨false,599⟩,⟨false,895⟩⟩, ⟨⟨true,256⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5556946308436⟩,⟨false,5558430557188⟩⟩,
        ⟨⟨true,493485569110⟩,⟨true,493060372999⟩⟩,
        ⟨⟨false,46690944626⟩,⟨false,46756200168⟩⟩, ⟨⟨true,4627835902⟩,⟨true,4619018946⟩⟩,
        ⟨⟨false,470930458⟩,⟨false,472067330⟩⟩, ⟨⟨true,49207582⟩,⟨true,49064106⟩⟩,
        ⟨⟨false,5195165⟩,⟨false,5213215⟩⟩, ⟨⟨true,559393⟩,⟨true,556951⟩⟩,
        ⟨⟨false,60208⟩,⟨false,60740⟩⟩, ⟨⟨true,6780⟩,⟨true,6460⟩⟩,
        ⟨⟨false,605⟩,⟨false,898⟩⟩, ⟨⟨true,257⟩,⟨false,35⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5796461177439⟩,⟨false,5797969576037⟩⟩, [
        ⟨⟨false,5773079577544⟩,⟨false,5774603296362⟩⟩,
        ⟨⟨true,496925828937⟩,⟨true,496487600765⟩⟩,
        ⟨⟨false,46597531368⟩,⟨false,46663308986⟩⟩, ⟨⟨true,4606947360⟩,⟨true,4598131193⟩⟩,
        ⟨⟨false,468431571⟩,⟨false,469565238⟩⟩, ⟨⟨true,48931562⟩,⟨true,48788603⟩⟩,
        ⟨⟨false,5165108⟩,⟨false,5183119⟩⟩, ⟨⟨true,556128⟩,⟨true,553646⟩⟩,
        ⟨⟨false,59834⟩,⟨false,60416⟩⟩, ⟨⟨true,6771⟩,⟨true,6403⟩⟩,
        ⟨⟨false,583⟩,⟨false,927⟩⟩, ⟨⟨true,288⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5796461177439⟩,⟨false,5797969576037⟩⟩,
        ⟨⟨true,499233155663⟩,⟨true,498795049719⟩⟩,
        ⟨⟨false,46832618810⟩,⟨false,46898515707⟩⟩, ⟨⟨true,4631459755⟩,⟨true,4622617842⟩⟩,
        ⟨⟨false,471024095⟩,⟨false,472161886⟩⟩, ⟨⟨true,49210119⟩,⟨true,49066573⟩⟩,
        ⟨⟨false,5195208⟩,⟨false,5213306⟩⟩, ⟨⟨true,559425⟩,⟨true,556935⟩⟩,
        ⟨⟨false,60192⟩,⟨false,60772⟩⟩, ⟨⟨true,6812⟩,⟨true,6444⟩⟩,
        ⟨⟨false,589⟩,⟨false,930⟩⟩, ⟨⟨true,289⟩,⟨false,51⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5962796330653⟩,⟨false,5964315237524⟩⟩, [
        ⟨⟨false,5939406369290⟩,⟨false,5940940650895⟩⟩,
        ⟨⟨true,498433866259⟩,⟨true,497986979842⟩⟩,
        ⟨⟨false,46614108616⟩,⟨false,46680067306⟩⟩, ⟨⟨true,4607153573⟩,⟨true,4598334063⟩⟩,
        ⟨⟨false,468434183⟩,⟨false,469567945⟩⟩, ⟨⟨true,48931625⟩,⟨true,48788618⟩⟩,
        ⟨⟨false,5165092⟩,⟨false,5183151⟩⟩, ⟨⟨true,556160⟩,⟨true,553630⟩⟩,
        ⟨⟨false,59818⟩,⟨false,60448⟩⟩, ⟨⟨true,6803⟩,⟨true,6387⟩⟩,
        ⟨⟨false,567⟩,⟨false,959⟩⟩, ⟨⟨true,320⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5962796330653⟩,⟨false,5964315237524⟩⟩,
        ⟨⟨true,500741295261⟩,⟨true,500294531068⟩⟩,
        ⟨⟨false,46849197380⟩,⟨false,46915275364⟩⟩, ⟨⟨true,4631665984⟩,⟨true,4622820732⟩⟩,
        ⟨⟨false,471026707⟩,⟨false,472164593⟩⟩, ⟨⟨true,49210182⟩,⟨true,49066588⟩⟩,
        ⟨⟨false,5195192⟩,⟨false,5213338⟩⟩, ⟨⟨true,559457⟩,⟨true,556919⟩⟩,
        ⟨⟨false,60176⟩,⟨false,60804⟩⟩, ⟨⟨true,6844⟩,⟨true,6428⟩⟩,
        ⟨⟨false,573⟩,⟨false,962⟩⟩, ⟨⟨true,321⟩,⟨false,67⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6077353028032⟩,⟨false,6078879130221⟩⟩, [
        ⟨⟨false,6053959954454⟩,⟨false,6055501458821⟩⟩,
        ⟨⟨true,497754688449⟩,⟨true,497301910023⟩⟩,
        ⟨⟨false,46620265808⟩,⟨false,46686303777⟩⟩, ⟨⟨true,4607090624⟩,⟨true,4598269909⟩⟩,
        ⟨⟨false,468434854⟩,⟨false,469568677⟩⟩, ⟨⟨true,48931638⟩,⟨true,48788583⟩⟩,
        ⟨⟨false,5165076⟩,⟨false,5183183⟩⟩, ⟨⟨true,556177⟩,⟨true,553599⟩⟩,
        ⟨⟨false,59802⟩,⟨false,60480⟩⟩, ⟨⟨true,6820⟩,⟨true,6356⟩⟩,
        ⟨⟨false,551⟩,⟨false,991⟩⟩, ⟨⟨true,337⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6077353028032⟩,⟨false,6078879130221⟩⟩,
        ⟨⟨true,500062085537⟩,⟨true,499609429607⟩⟩,
        ⟨⟨false,46855354922⟩,⟨false,46921512187⟩⟩, ⟨⟨true,4631603029⟩,⟨true,4622756575⟩⟩,
        ⟨⟨false,471027378⟩,⟨false,472165325⟩⟩, ⟨⟨true,49210195⟩,⟨true,49066553⟩⟩,
        ⟨⟨false,5195176⟩,⟨false,5213370⟩⟩, ⟨⟨true,559474⟩,⟨true,556888⟩⟩,
        ⟨⟨false,60160⟩,⟨false,60836⟩⟩, ⟨⟨true,6861⟩,⟨true,6397⟩⟩,
        ⟨⟨false,557⟩,⟨false,994⟩⟩, ⟨⟨true,338⟩,⟨false,98⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6155595164668⟩,⟨false,6157129467638⟩⟩, [
        ⟨⟨false,6132184039477⟩,⟨false,6133733822210⟩⟩,
        ⟨⟨true,496112701717⟩,⟨true,495655848778⟩⟩,
        ⟨⟨false,46656205468⟩,⟨false,46722405759⟩⟩, ⟨⟨true,4606273785⟩,⟨true,4597447397⟩⟩,
        ⟨⟨false,468454030⟩,⟨false,469588059⟩⟩, ⟨⟨true,48931196⟩,⟨true,48788091⟩⟩,
        ⟨⟨false,5165066⟩,⟨false,5183221⟩⟩, ⟨⟨true,556193⟩,⟨true,553567⟩⟩,
        ⟨⟨false,59786⟩,⟨false,60512⟩⟩, ⟨⟨true,6836⟩,⟨true,6324⟩⟩,
        ⟨⟨false,535⟩,⟨false,1023⟩⟩, ⟨⟨true,353⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6155595164668⟩,⟨false,6157129467638⟩⟩,
        ⟨⟨true,498419688394⟩,⟨true,497962958985⟩⟩,
        ⟨⟨false,46891304223⟩,⟨false,46957623815⟩⟩, ⟨⟨true,4630785960⟩,⟨true,4621933828⟩⟩,
        ⟨⟨false,471046557⟩,⟨false,472184712⟩⟩, ⟨⟨true,49209753⟩,⟨true,49066061⟩⟩,
        ⟨⟨false,5195166⟩,⟨false,5213408⟩⟩, ⟨⟨true,559490⟩,⟨true,556856⟩⟩,
        ⟨⟨false,60144⟩,⟨false,60868⟩⟩, ⟨⟨true,6877⟩,⟨true,6365⟩⟩,
        ⟨⟨false,541⟩,⟨false,1026⟩⟩, ⟨⟨true,354⟩,⟨false,130⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6208592474534⟩,⟨false,6210134574785⟩⟩, [
        ⟨⟨false,6185146194878⟩,⟨false,6186703865283⟩⟩,
        ⟨⟨true,494199781953⟩,⟨true,493740073858⟩⟩,
        ⟨⟨false,46726301823⟩,⟨false,46792697298⟩⟩, ⟨⟨true,4603668919⟩,⟨true,4594831889⟩⟩,
        ⟨⟨false,468552112⟩,⟨false,469686726⟩⟩, ⟨⟨true,48927477⟩,⟨true,48784301⟩⟩,
        ⟨⟨false,5165187⟩,⟨false,5183390⟩⟩, ⟨⟨true,556209⟩,⟨true,553535⟩⟩,
        ⟨⟨false,59770⟩,⟨false,60544⟩⟩, ⟨⟨true,6852⟩,⟨true,6292⟩⟩,
        ⟨⟨false,519⟩,⟨false,1055⟩⟩, ⟨⟨true,369⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6208592474534⟩,⟨false,6210134574785⟩⟩,
        ⟨⟨true,496505462241⟩,⟨true,496045879332⟩⟩,
        ⟨⟨false,46961449786⟩,⟨false,47027964557⟩⟩, ⟨⟨true,4628179217⟩,⟨true,4619316439⟩⟩,
        ⟨⟨false,471144711⟩,⟨false,472283451⟩⟩, ⟨⟨true,49206030⟩,⟨true,49062268⟩⟩,
        ⟨⟨false,5195287⟩,⟨false,5213577⟩⟩, ⟨⟨true,559506⟩,⟨true,556824⟩⟩,
        ⟨⟨false,60128⟩,⟨false,60900⟩⟩, ⟨⟨true,6893⟩,⟨true,6333⟩⟩,
        ⟨⟨false,525⟩,⟨false,1058⟩⟩, ⟨⟨true,370⟩,⟨false,162⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6244193282572⟩,⟨false,6245742138038⟩⟩, [
        ⟨⟨false,6220699737501⟩,⟨false,6222264246669⟩⟩,
        ⟨⟨true,492375470337⟩,⟨true,491913738648⟩⟩,
        ⟨⟨false,46820587608⟩,⟨false,46887177150⟩⟩, ⟨⟨true,4598760819⟩,⟨true,4589909300⟩⟩,
        ⟨⟨false,468809388⟩,⟨false,469945032⟩⟩, ⟨⟨true,48913920⟩,⟨true,48770630⟩⟩,
        ⟨⟨false,5165884⟩,⟨false,5184139⟩⟩, ⟨⟨true,556194⟩,⟨true,553472⟩⟩,
        ⟨⟨false,59754⟩,⟨false,60576⟩⟩, ⟨⟨true,6868⟩,⟨true,6260⟩⟩,
        ⟨⟨false,503⟩,⟨false,1087⟩⟩, ⟨⟨true,385⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6244193282572⟩,⟨false,6245742138038⟩⟩,
        ⟨⟨true,494678690298⟩,⟨true,494217085707⟩⟩,
        ⟨⟨false,47055864554⟩,⟨false,47122573399⟩⟩, ⟨⟨true,4623264308⟩,⟨true,4614387034⟩⟩,
        ⟨⟨false,471402345⟩,⟨false,472542121⟩⟩, ⟨⟨true,49192455⟩,⟨true,49048580⟩⟩,
        ⟨⟨false,5195985⟩,⟨false,5214326⟩⟩, ⟨⟨true,559491⟩,⟨true,556761⟩⟩,
        ⟨⟨false,60112⟩,⟨false,60932⟩⟩, ⟨⟨true,6909⟩,⟨true,6301⟩⟩,
        ⟨⟨false,509⟩,⟨false,1090⟩⟩, ⟨⟨true,386⟩,⟨false,194⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6267910229967⟩,⟨false,6269464603948⟩⟩, [
        ⟨⟨false,6244363887589⟩,⟨false,6245933983658⟩⟩,
        ⟨⟨true,490800165420⟩,⟨true,490336987188⟩⟩,
        ⟨⟨false,46925906599⟩,⟨false,46992671640⟩⟩, ⟨⟨true,4591688983⟩,⟨true,4582820627⟩⟩,
        ⟨⟨false,469286264⟩,⟨false,470423408⟩⟩, ⟨⟨true,48881646⟩,⟨true,48738192⟩⟩,
        ⟨⟨false,5168055⟩,⟨false,5186366⟩⟩, ⟨⟨true,556067⟩,⟨true,553297⟩⟩,
        ⟨⟨false,59740⟩,⟨false,60610⟩⟩, ⟨⟨true,6884⟩,⟨true,6228⟩⟩,
        ⟨⟨false,487⟩,⟨false,1119⟩⟩, ⟨⟨true,401⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6267910229967⟩,⟨false,6269464603948⟩⟩,
        ⟨⟨true,493099840307⟩,⟨true,492636790977⟩⟩,
        ⟨⟨false,47161422614⟩,⟨false,47228306998⟩⟩, ⟨⟨true,4616176283⟩,⟨true,4607282156⟩⟩,
        ⟨⟨false,471880323⟩,⟨false,473021602⟩⟩, ⟨⟨true,49160108⟩,⟨true,49016062⟩⟩,
        ⟨⟨false,5198164⟩,⟨false,5216562⟩⟩, ⟨⟨true,559364⟩,⟨true,556586⟩⟩,
        ⟨⟨false,60098⟩,⟨false,60966⟩⟩, ⟨⟨true,6925⟩,⟨true,6269⟩⟩,
        ⟨⟨false,493⟩,⟨false,1122⟩⟩, ⟨⟨true,402⟩,⟨false,226⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6283579567273⟩,⟨false,6285138264841⟩⟩, [
        ⟨⟨false,6259980559489⟩,⟨false,6261555030585⟩⟩,
        ⟨⟨true,489521311108⟩,⟨true,489057083749⟩⟩,
        ⟨⟨false,47030931839⟩,⟨false,47097847050⟩⟩, ⟨⟨true,4583038840⟩,⟨true,4574152960⟩⟩,
        ⟨⟨false,470000758⟩,⟨false,471139786⟩⟩, ⟨⟨true,48822484⟩,⟨true,48678792⟩⟩,
        ⟨⟨false,5172948⟩,⟨false,5191326⟩⟩, ⟨⟨true,555680⟩,⟨true,552861⟩⟩,
        ⟨⟨false,59750⟩,⟨false,60669⟩⟩, ⟨⟨true,6900⟩,⟨true,6196⟩⟩,
        ⟨⟨false,471⟩,⟨false,1151⟩⟩, ⟨⟨true,417⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6283579567273⟩,⟨false,6285138264841⟩⟩,
        ⟨⟨true,491816648283⟩,⟨true,491352551508⟩⟩,
        ⟨⟨false,47266806144⟩,⟨false,47333840784⟩⟩, ⟨⟨true,4607496454⟩,⟨true,4598584785⟩⟩,
        ⟨⟨false,472597285⟩,⟨false,473740448⟩⟩, ⟨⟨true,49100739⟩,⟨true,48956457⟩⟩,
        ⟨⟨false,5203076⟩,⟨false,5221539⟩⟩, ⟨⟨true,558976⟩,⟨true,556149⟩⟩,
        ⟨⟨false,60109⟩,⟨false,61025⟩⟩, ⟨⟨true,6941⟩,⟨true,6237⟩⟩,
        ⟨⟨false,477⟩,⟨false,1154⟩⟩, ⟨⟨true,418⟩,⟨false,258⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6293846373662⟩,⟨false,6295408351280⟩⟩, [
        ⟨⟨false,6270198758706⟩,⟨false,6271776545964⟩⟩,
        ⟨⟨true,488527348922⟩,⟨true,488062346908⟩⟩,
        ⟨⟨false,47127815942⟩,⟨false,47194855058⟩⟩, ⟨⟨true,4573575810⟩,⟨true,4564672993⟩⟩,
        ⟨⟨false,470926955⟩,⟨false,472068114⟩⟩, ⟨⟨true,48731664⟩,⟨true,48587676⟩⟩,
        ⟨⟨false,5181853⟩,⟨false,5200306⟩⟩, ⟨⟨true,554826⟩,⟨true,551956⟩⟩,
        ⟨⟨false,59812⟩,⟨false,60780⟩⟩, ⟨⟨true,6916⟩,⟨true,6164⟩⟩,
        ⟨⟨false,455⟩,⟨false,1183⟩⟩, ⟨⟨true,433⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6293846373662⟩,⟨false,6295408351280⟩⟩,
        ⟨⟨true,490817938352⟩,⟨true,490353068140⟩⟩,
        ⟨⟨false,47364154931⟩,⟨false,47431313600⟩⟩, ⟨⟨true,4597987848⟩,⟨true,4589059210⟩⟩,
        ⟨⟨false,473527963⟩,⟨false,474673262⟩⟩, ⟨⟨true,49009481⟩,⟨true,48864900⟩⟩,
        ⟨⟨false,5212025⟩,⟨false,5230561⟩⟩, ⟨⟨true,558118⟩,⟨true,555239⟩⟩,
        ⟨⟨false,60172⟩,⟨false,61136⟩⟩, ⟨⟨true,6957⟩,⟨true,6205⟩⟩,
        ⟨⟨false,461⟩,⟨false,1186⟩⟩, ⟨⟨true,434⟩,⟨false,290⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6300517712782⟩,⟨false,6302082114409⟩⟩, [
        ⟨⟨false,6276827748178⟩,⟨false,6278407983134⟩⟩,
        ⟨⟨true,487780134772⟩,⟨true,487314563272⟩⟩,
        ⟨⟨false,47212170947⟩,⟨false,47279309525⟩⟩, ⟨⟨true,4564038100⟩,⟨true,4555119764⟩⟩,
        ⟨⟨false,472007013⟩,⟨false,473150436⟩⟩, ⟨⟨true,48609185⟩,⟨true,48464849⟩⟩,
        ⟨⟨false,5195747⟩,⟨false,5214286⟩⟩, ⟨⟨true,553268⟩,⟨true,550344⟩⟩,
        ⟨⟨false,59968⟩,⟨false,60984⟩⟩, ⟨⟨true,6919⟩,⟨true,6119⟩⟩,
        ⟨⟨false,439⟩,⟨false,1215⟩⟩, ⟨⟨true,449⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6300517712782⟩,⟨false,6302082114409⟩⟩,
        ⟨⟨true,490065935760⟩,⟨true,489600496749⟩⟩,
        ⟨⟨false,47449052185⟩,⟨false,47516310499⟩⟩, ⟨⟨true,4588388637⟩,⟨true,4579444436⟩⟩,
        ⟨⟨false,474615005⟩,⟨false,475762579⟩⟩, ⟨⟨true,48886207⟩,⟨true,48741279⟩⟩,
        ⟨⟨false,5226007⟩,⟨false,5244632⟩⟩, ⟨⟨true,556546⟩,⟨true,553616⟩⟩,
        ⟨⟨false,60329⟩,⟨false,61342⟩⟩, ⟨⟨true,6960⟩,⟨true,6160⟩⟩,
        ⟨⟨false,445⟩,⟨false,1218⟩⟩, ⟨⟨true,450⟩,⟨false,322⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5473574453985⟩,⟨false,5480174438930⟩⟩, [
        ⟨⟨false,5439610818493⟩,⟨false,5446216143812⟩⟩,
        ⟨⟨true,607264936357⟩,⟨true,606063053271⟩⟩,
        ⟨⟨false,67616441698⟩,⟨false,67803231030⟩⟩, ⟨⟨true,7580635602⟩,⟨true,7553800089⟩⟩,
        ⟨⟨false,844988176⟩,⟨false,848666871⟩⟩, ⟨⟨true,95134462⟩,⟨true,94645551⟩⟩,
        ⟨⟨false,10614643⟩,⟨false,10678246⟩⟩, ⟨⟨true,1200101⟩,⟨true,1191934⟩⟩,
        ⟨⟨false,133994⟩,⟨false,135061⟩⟩, ⟨⟨true,15234⟩,⟨true,15065⟩⟩,
        ⟨⟨false,1674⟩,⟨false,1742⟩⟩, ⟨⟨true,223⟩,⟨true,163⟩⟩], [
        ⟨⟨false,5473574453985⟩,⟨false,5480174438930⟩⟩,
        ⟨⟨true,611061623724⟩,⟨true,609857345782⟩⟩,
        ⟨⟨false,68040884764⟩,⟨false,68228281103⟩⟩, ⟨⟨true,7628283550⟩,⟨true,7601341559⟩⟩,
        ⟨⟨false,850320081⟩,⟨false,854015083⟩⟩, ⟨⟨true,95735532⟩,⟨true,95244293⟩⟩,
        ⟨⟨false,10681960⟩,⟨false,10745880⟩⟩, ⟨⟨true,1207722⟩,⟨true,1199512⟩⟩,
        ⟨⟨false,134852⟩,⟨false,135921⟩⟩, ⟨⟨true,15333⟩,⟨true,15162⟩⟩,
        ⟨⟨false,1685⟩,⟨false,1754⟩⟩, ⟨⟨true,224⟩,⟨true,163⟩⟩, ⟨⟨true,6⟩,⟨false,49⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8924854415165⟩,⟨false,8935103592504⟩⟩, [
        ⟨⟨false,8874607763879⟩,⟨false,8884869016488⟩⟩,
        ⟨⟨true,941399452311⟩,⟨true,939563033866⟩⟩,
        ⟨⟨false,100053667447⟩,⟨false,100329812952⟩⟩,
        ⟨⟨true,10752612513⟩,⟨true,10714333495⟩⟩, ⟨⟨false,1153473661⟩,⟨false,1158540827⟩⟩,
        ⟨⟨true,125458805⟩,⟨true,124807130⟩⟩, ⟨⟨false,13568591⟩,⟨false,13650849⟩⟩,
        ⟨⟨true,1491997⟩,⟨true,1481699⟩⟩, ⟨⟨false,162450⟩,⟨false,163787⟩⟩,
        ⟨⟨true,18085⟩,⟨true,17844⟩⟩, ⟨⟨false,1923⟩,⟨false,2046⟩⟩, ⟨⟨true,276⟩,⟨true,164⟩⟩], [
        ⟨⟨false,8924854415165⟩,⟨false,8935103592504⟩⟩,
        ⟨⟨true,946783409136⟩,⟨true,944943880469⟩⟩,
        ⟨⟨false,100632968157⟩,⟨false,100909926483⟩⟩,
        ⟨⟨true,10815435126⟩,⟨true,10777016006⟩⟩, ⟨⟨false,1160288461⟩,⟨false,1165376570⟩⟩,
        ⟨⟨true,126205938⟩,⟨true,125551345⟩⟩, ⟨⟨false,13650202⟩,⟨false,13732852⟩⟩,
        ⟨⟨true,1501033⟩,⟨true,1490685⟩⟩, ⟨⟨false,163448⟩,⟨false,164785⟩⟩,
        ⟨⟨true,18199⟩,⟨true,17954⟩⟩, ⟨⟨false,1935⟩,⟨false,2060⟩⟩, ⟨⟨true,277⟩,⟨true,164⟩⟩,
        ⟨⟨true,22⟩,⟨false,81⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11081924649618⟩,⟨false,11094134542520⟩⟩, [
        ⟨⟨false,11024286932351⟩,⟨false,11036514151471⟩⟩,
        ⟨⟨true,1119455943886⟩,⟨true,1117290911457⟩⟩,
        ⟨⟨false,114784347403⟩,⟨false,115101766390⟩⟩,
        ⟨⟨true,11981165318⟩,⟨true,11938267801⟩⟩, ⟨⟨false,1255412912⟩,⟨false,1260965744⟩⟩,
        ⟨⟨true,134018369⟩,⟨true,133317523⟩⟩, ⟨⟨false,14280708⟩,⟨false,14367841⟩⟩,
        ⟨⟨true,1552206⟩,⟨true,1541406⟩⟩, ⟨⟨false,167448⟩,⟨false,168874⟩⟩,
        ⟨⟨true,18537⟩,⟨true,18244⟩⟩, ⟨⟨false,1932⟩,⟨false,2107⟩⟩, ⟨⟨true,308⟩,⟨true,148⟩⟩], [
        ⟨⟨false,11081924649618⟩,⟨false,11094134542520⟩⟩,
        ⟨⟨true,1125454169663⟩,⟨true,1123285867057⟩⟩,
        ⟨⟨false,115414796507⟩,⟨false,115733092225⟩⟩,
        ⟨⟨true,12048267728⟩,⟨true,12005220473⟩⟩, ⟨⟨false,1262585030⟩,⟨false,1268159983⟩⟩,
        ⟨⟨true,134795599⟩,⟨true,134091705⟩⟩, ⟨⟨false,14364835⟩,⟨false,14452377⟩⟩,
        ⟨⟨true,1561455⟩,⟨true,1550606⟩⟩, ⟨⟨false,168463⟩,⟨false,169890⟩⟩,
        ⟨⟨true,18651⟩,⟨true,18355⟩⟩, ⟨⟨false,1945⟩,⟨false,2122⟩⟩, ⟨⟨true,309⟩,⟨true,148⟩⟩,
        ⟨⟨true,38⟩,⟨false,113⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12418284186237⟩,⟨false,12431510609730⟩⟩, [
        ⟨⟨false,12357526240466⟩,⟨false,12370773355835⟩⟩,
        ⟨⟨true,1210522965277⟩,⟨true,1208190497531⟩⟩,
        ⟨⟨false,121004895544⟩,⟨false,121340635153⟩⟩,
        ⟨⟨true,12410148022⟩,⟨true,12365509521⟩⟩, ⟨⟨false,1284860943⟩,⟨false,1290567863⟩⟩,
        ⟨⟨true,136068173⟩,⟨true,135354230⟩⟩, ⟨⟨false,14422026⟩,⟨false,14510270⟩⟩,
        ⟨⟨true,1562151⟩,⟨true,1551227⟩⟩, ⟨⟨false,168113⟩,⟨false,169592⟩⟩,
        ⟨⟨true,18611⟩,⟨true,18268⟩⟩, ⟨⟨false,1916⟩,⟨false,2139⟩⟩, ⟨⟨true,340⟩,⟨true,132⟩⟩], [
        ⟨⟨false,12418284186237⟩,⟨false,12431510609730⟩⟩,
        ⟨⟨true,1216735508018⟩,⟨true,1214399758882⟩⟩,
        ⟨⟨false,121650115968⟩,⟨false,121986750162⟩⟩,
        ⟨⟨true,12478274513⟩,⟨true,12433483831⟩⟩, ⟨⟨false,1292103956⟩,⟨false,1297833253⟩⟩,
        ⟨⟨true,136850361⟩,⟨true,136133347⟩⟩, ⟨⟨false,14506498⟩,⟨false,14595154⟩⟩,
        ⟨⟨true,1571424⟩,⟨true,1560448⟩⟩, ⟨⟨false,169129⟩,⟨false,170611⟩⟩,
        ⟨⟨true,18725⟩,⟨true,18379⟩⟩, ⟨⟨false,1929⟩,⟨false,2154⟩⟩, ⟨⟨true,341⟩,⟨true,132⟩⟩,
        ⟨⟨true,54⟩,⟨false,145⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13238932879663⟩,⟨false,13252661904787⟩⟩, [
        ⟨⟨false,13176986968415⟩,⟨false,13190738541917⟩⟩,
        ⟨⟨true,1254528792083⟩,⟨true,1252112255279⟩⟩,
        ⟨⟨false,123373361665⟩,⟨false,123716804561⟩⟩,
        ⟨⟨true,12539214688⟩,⟨true,12493981195⟩⟩, ⟨⟨false,1291869076⟩,⟨false,1297618437⟩⟩,
        ⟨⟨true,136455444⟩,⟨true,135738582⟩⟩, ⟨⟨false,14443200⟩,⟨false,14531667⟩⟩,
        ⟨⟨true,1563360⟩,⟨true,1552379⟩⟩, ⟨⟨false,168154⟩,⟨false,169682⟩⟩,
        ⟨⟨true,18643⟩,⟨true,18252⟩⟩, ⟨⟨false,1900⟩,⟨false,2171⟩⟩, ⟨⟨true,372⟩,⟨true,116⟩⟩], [
        ⟨⟨false,13238932879663⟩,⟨false,13252661904787⟩⟩,
        ⟨⟨true,1260805761819⟩,⟨true,1258385955043⟩⟩,
        ⟨⟨false,124022097228⟩,⟨false,124366439088⟩⟩,
        ⟨⟨true,12607534494⟩,⟨true,12562148297⟩⟩, ⟨⟨false,1299122719⟩,⟨false,1304894496⟩⟩,
        ⟨⟨true,137238225⟩,⟨true,136518286⟩⟩, ⟨⟨false,14527704⟩,⟨false,14616583⟩⟩,
        ⟨⟨true,1572636⟩,⟨true,1561601⟩⟩, ⟨⟨false,169170⟩,⟨false,170701⟩⟩,
        ⟨⟨true,18757⟩,⟨true,18363⟩⟩, ⟨⟨false,1913⟩,⟨false,2186⟩⟩, ⟨⟨true,373⟩,⟨true,116⟩⟩,
        ⟨⟨true,70⟩,⟨false,177⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13738468176100⟩,⟨false,13752429130440⟩⟩, [
        ⟨⟨false,13676138202627⟩,⟨false,13690122582350⟩⟩,
        ⟨⟨true,1274004312374⟩,⟨true,1271545905166⟩⟩,
        ⟨⟨false,124138805476⟩,⟨false,124485240816⟩⟩,
        ⟨⟨true,12569871344⟩,⟨true,12524463115⟩⟩, ⟨⟨false,1293095469⟩,⟨false,1298854211⟩⟩,
        ⟨⟨true,136505754⟩,⟨true,135788381⟩⟩, ⟨⟨false,14445218⟩,⟨false,14533753⟩⟩,
        ⟨⟨true,1563469⟩,⟨true,1552440⟩⟩, ⟨⟨false,168138⟩,⟨false,169714⟩⟩,
        ⟨⟨true,18675⟩,⟨true,18236⟩⟩, ⟨⟨false,1884⟩,⟨false,2203⟩⟩, ⟨⟨true,404⟩,⟨true,100⟩⟩], [
        ⟨⟨false,13738468176100⟩,⟨false,13752429130440⟩⟩,
        ⟨⟨true,1280296569653⟩,⟨true,1277834899100⟩⟩,
        ⟨⟨false,124788156379⟩,⟨false,125135491596⟩⟩,
        ⟨⟨true,12638216228⟩,⟨true,12592655212⟩⟩, ⟨⟨false,1300350138⟩,⟨false,1306131297⟩⟩,
        ⟨⟨true,137288579⟩,⟨true,136568128⟩⟩, ⟨⟨false,14529725⟩,⟨false,14618671⟩⟩,
        ⟨⟨true,1572745⟩,⟨true,1561662⟩⟩, ⟨⟨false,169154⟩,⟨false,170733⟩⟩,
        ⟨⟨true,18789⟩,⟨true,18347⟩⟩, ⟨⟨false,1897⟩,⟨false,2218⟩⟩, ⟨⟨true,405⟩,⟨true,100⟩⟩,
        ⟨⟨true,86⟩,⟨false,209⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14039872868778⟩,⟨false,14053929129811⟩⟩, [
        ⟨⟨false,13977451649635⟩,⟨false,13991531665774⟩⟩,
        ⟨⟨true,1281312492230⟩,⟨true,1278833145879⟩⟩,
        ⟨⟨false,124320432651⟩,⟨false,124667875833⟩⟩,
        ⟨⟨true,12574559168⟩,⟨true,12529112108⟩⟩, ⟨⟨false,1293217212⟩,⟨false,1298977364⟩⟩,
        ⟨⟨true,136509072⟩,⟨true,135791614⟩⟩, ⟨⟨false,14445283⟩,⟨false,14533866⟩⟩,
        ⟨⟨true,1563501⟩,⟨true,1552424⟩⟩, ⟨⟨false,168122⟩,⟨false,169746⟩⟩,
        ⟨⟨true,18707⟩,⟨true,18220⟩⟩, ⟨⟨false,1868⟩,⟨false,2235⟩⟩, ⟨⟨true,436⟩,⟨true,84⟩⟩], [
        ⟨⟨false,14039872868778⟩,⟨false,14053929129811⟩⟩,
        ⟨⟨true,1287607083318⟩,⟨true,1285124475208⟩⟩,
        ⟨⟨false,124969844716⟩,⟨false,125318187918⟩⟩,
        ⟨⟨true,12642905693⟩,⟨true,12597305839⟩⟩, ⟨⟨false,1300471927⟩,⟨false,1306254495⟩⟩,
        ⟨⟨true,137291898⟩,⟨true,136571362⟩⟩, ⟨⟨false,14529790⟩,⟨false,14618784⟩⟩,
        ⟨⟨true,1572777⟩,⟨true,1561646⟩⟩, ⟨⟨false,169138⟩,⟨false,170765⟩⟩,
        ⟨⟨true,18821⟩,⟨true,18331⟩⟩, ⟨⟨false,1881⟩,⟨false,2250⟩⟩, ⟨⟨true,437⟩,⟨true,84⟩⟩,
        ⟨⟨true,102⟩,⟨false,241⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14220136771545⟩,⟨false,14234223352901⟩⟩, [
        ⟨⟨false,14157705948122⟩,⟨false,14171816352098⟩⟩,
        ⟨⟨true,1283009190769⟩,⟨true,1280519128540⟩⟩,
        ⟨⟨false,124339458912⟩,⟨false,124687130169⟩⟩,
        ⟨⟨true,12574799722⟩,⟨true,12529348412⟩⟩, ⟨⟨false,1293220294⟩,⟨false,1298980559⟩⟩,
        ⟨⟨true,136509142⟩,⟨true,135791635⟩⟩, ⟨⟨false,14445267⟩,⟨false,14533898⟩⟩,
        ⟨⟨true,1563533⟩,⟨true,1552408⟩⟩, ⟨⟨false,168106⟩,⟨false,169778⟩⟩,
        ⟨⟨true,18739⟩,⟨true,18204⟩⟩, ⟨⟨false,1852⟩,⟨false,2267⟩⟩, ⟨⟨true,468⟩,⟨true,68⟩⟩], [
        ⟨⟨false,14220136771545⟩,⟨false,14234223352901⟩⟩,
        ⟨⟨true,1289303901077⟩,⟨true,1286810577086⟩⟩,
        ⟨⟨false,124988872542⟩,⟨false,125337443825⟩⟩,
        ⟨⟨true,12643146269⟩,⟨true,12597542165⟩⟩, ⟨⟨false,1300475009⟩,⟨false,1306257690⟩⟩,
        ⟨⟨true,137291968⟩,⟨true,136571383⟩⟩, ⟨⟨false,14529774⟩,⟨false,14618816⟩⟩,
        ⟨⟨true,1572809⟩,⟨true,1561630⟩⟩, ⟨⟨false,169122⟩,⟨false,170797⟩⟩,
        ⟨⟨true,18853⟩,⟨true,18315⟩⟩, ⟨⟨false,1865⟩,⟨false,2282⟩⟩, ⟨⟨true,469⟩,⟨true,68⟩⟩,
        ⟨⟨true,118⟩,⟨false,273⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14326996081760⟩,⟨false,14341099637466⟩⟩, [
        ⟨⟨false,14264562628217⟩,⟨false,14278690033959⟩⟩,
        ⟨⟨true,1282420885990⟩,⟨true,1279924674364⟩⟩,
        ⟨⟨false,124344653714⟩,⟨false,124692400785⟩⟩,
        ⟨⟨true,12574748069⟩,⟨true,12529295650⟩⟩, ⟨⟨false,1293220827⟩,⟨false,1298981151⟩⟩,
        ⟨⟨true,136509155⟩,⟨true,135791600⟩⟩, ⟨⟨false,14445251⟩,⟨false,14533930⟩⟩,
        ⟨⟨true,1563550⟩,⟨true,1552377⟩⟩, ⟨⟨false,168090⟩,⟨false,169810⟩⟩,
        ⟨⟨true,18756⟩,⟨true,18173⟩⟩, ⟨⟨false,1836⟩,⟨false,2299⟩⟩, ⟨⟨true,485⟩,⟨true,37⟩⟩], [
        ⟨⟨false,14326996081760⟩,⟨false,14341099637466⟩⟩,
        ⟨⟨true,1288715570072⟩,⟨true,1286216096929⟩⟩,
        ⟨⟨false,124994067626⟩,⟨false,125342714719⟩⟩,
        ⟨⟨true,12643094613⟩,⟨true,12597489400⟩⟩, ⟨⟨false,1300475542⟩,⟨false,1306258282⟩⟩,
        ⟨⟨true,137291981⟩,⟨true,136571348⟩⟩, ⟨⟨false,14529758⟩,⟨false,14618848⟩⟩,
        ⟨⟨true,1572826⟩,⟨true,1561599⟩⟩, ⟨⟨false,169106⟩,⟨false,170829⟩⟩,
        ⟨⟨true,18870⟩,⟨true,18284⟩⟩, ⟨⟨false,1849⟩,⟨false,2314⟩⟩, ⟨⟨true,486⟩,⟨true,37⟩⟩,
        ⟨⟨true,134⟩,⟨false,305⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14389780876268⟩,⟨false,14403904351719⟩⟩, [
        ⟨⟨false,14327333570465⟩,⟨false,14341480966756⟩⟩,
        ⟨⟨true,1281133885157⟩,⟨true,1278633616038⟩⟩,
        ⟨⟨false,124372206200⟩,⟨false,124720108665⟩⟩,
        ⟨⟨true,12574134605⟩,⟨true,12528677043⟩⟩, ⟨⟨false,1293234949⟩,⟨false,1298995467⟩⟩,
        ⟨⟨true,136508844⟩,⟨true,135791237⟩⟩, ⟨⟨false,14445238⟩,⟨false,14533965⟩⟩,
        ⟨⟨true,1563566⟩,⟨true,1552345⟩⟩, ⟨⟨false,168074⟩,⟨false,169842⟩⟩,
        ⟨⟨true,18772⟩,⟨true,18141⟩⟩, ⟨⟨false,1820⟩,⟨false,2331⟩⟩, ⟨⟨true,501⟩,⟨true,5⟩⟩], [
        ⟨⟨false,14389780876268⟩,⟨false,14403904351719⟩⟩,
        ⟨⟨true,1287428260771⟩,⟨true,1284924730956⟩⟩,
        ⟨⟨false,125021627227⟩,⟨false,125370429703⟩⟩,
        ⟨⟨true,12642480979⟩,⟨true,12596870625⟩⟩, ⟨⟨false,1300489667⟩,⟨false,1306272601⟩⟩,
        ⟨⟨true,137291670⟩,⟨true,136570985⟩⟩, ⟨⟨false,14529745⟩,⟨false,14618883⟩⟩,
        ⟨⟨true,1572842⟩,⟨true,1561567⟩⟩, ⟨⟨false,169090⟩,⟨false,170861⟩⟩,
        ⟨⟨true,18886⟩,⟨true,18252⟩⟩, ⟨⟨false,1833⟩,⟨false,2346⟩⟩, ⟨⟨true,502⟩,⟨true,5⟩⟩,
        ⟨⟨true,150⟩,⟨false,337⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14426346294133⟩,⟨false,14440487330219⟩⟩, [
        ⟨⟨false,14363875425177⟩,⟨false,14378040453795⟩⟩,
        ⟨⟨true,1279833638873⟩,⟨true,1277330575238⟩⟩,
        ⟨⟨false,124419154390⟩,⟨false,124767237704⟩⟩,
        ⟨⟨true,12572414839⟩,⟨true,12526947892⟩⟩, ⟨⟨false,1293298801⟩,⟨false,1299059813⟩⟩,
        ⟨⟨true,136506465⟩,⟨true,135788789⟩⟩, ⟨⟨false,14445305⟩,⟨false,14534080⟩⟩,
        ⟨⟨true,1563582⟩,⟨true,1552313⟩⟩, ⟨⟨false,168058⟩,⟨false,169874⟩⟩,
        ⟨⟨true,18788⟩,⟨true,18109⟩⟩, ⟨⟨false,1804⟩,⟨false,2363⟩⟩, ⟨⟨true,517⟩,⟨false,27⟩⟩], [
        ⟨⟨false,14426346294133⟩,⟨false,14440487330219⟩⟩,
        ⟨⟨true,1286127151413⟩,⟨true,1283620828173⟩⟩,
        ⟨⟨false,125068607475⟩,⟨false,125417590806⟩⟩,
        ⟨⟨true,12640760008⟩,⟨true,12595140269⟩⟩, ⟨⟨false,1300553567⟩,⟨false,1306336995⟩⟩,
        ⟨⟨true,137289289⟩,⟨true,136568533⟩⟩, ⟨⟨false,14529812⟩,⟨false,14618998⟩⟩,
        ⟨⟨true,1572858⟩,⟨true,1561535⟩⟩, ⟨⟨false,169074⟩,⟨false,170893⟩⟩,
        ⟨⟨true,18902⟩,⟨true,18220⟩⟩, ⟨⟨false,1817⟩,⟨false,2378⟩⟩, ⟨⟨true,518⟩,⟨false,27⟩⟩,
        ⟨⟨true,166⟩,⟨false,369⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14447454948852⟩,⟨false,14461609659066⟩⟩, [
        ⟨⟨false,14384956653165⟩,⟨false,14399135411367⟩⟩,
        ⟨⟨true,1278763921323⟩,⟨true,1276258889839⟩⟩,
        ⟨⟨false,124473829659⟩,⟨false,124822085296⟩⟩,
        ⟨⟨true,12569599808⟩,⟨true,12524120446⟩⟩, ⟨⟨false,1293444766⟩,⟨false,1299206636⟩⟩,
        ⟨⟨true,136498864⟩,⟨true,135781087⟩⟩, ⟨⟨false,14445682⟩,⟨false,14534508⟩⟩,
        ⟨⟨true,1563585⟩,⟨true,1552268⟩⟩, ⟨⟨false,168042⟩,⟨false,169906⟩⟩,
        ⟨⟨true,18804⟩,⟨true,18077⟩⟩, ⟨⟨false,1788⟩,⟨false,2395⟩⟩, ⟨⟨true,533⟩,⟨false,59⟩⟩], [
        ⟨⟨false,14447454948852⟩,⟨false,14461609659066⟩⟩,
        ⟨⟨true,1285056021813⟩,⟨true,1282547731679⟩⟩,
        ⟨⟨false,125123355967⟩,⟨false,125472511665⟩⟩,
        ⟨⟨true,12637941155⟩,⟨true,12592308993⟩⟩, ⟨⟨false,1300699732⟩,⟨false,1306484019⟩⟩,
        ⟨⟨true,137281677⟩,⟨true,136560822⟩⟩, ⟨⟨false,14530191⟩,⟨false,14619426⟩⟩,
        ⟨⟨true,1572861⟩,⟨true,1561490⟩⟩, ⟨⟨false,169058⟩,⟨false,170925⟩⟩,
        ⟨⟨true,18918⟩,⟨true,18188⟩⟩, ⟨⟨false,1801⟩,⟨false,2410⟩⟩, ⟨⟨true,534⟩,⟨false,59⟩⟩,
        ⟨⟨true,182⟩,⟨false,401⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14459533769192⟩,⟨false,14473698382906⟩⟩, [
        ⟨⟨false,14397009038909⟩,⟨false,14411197736836⟩⟩,
        ⟨⟨true,1277968677208⟩,⟨true,1275462230086⟩⟩,
        ⟨⟨false,124526529169⟩,⟨false,124874934173⟩⟩,
        ⟨⟨true,12566092192⟩,⟨true,12520599181⟩⟩, ⟨⟨false,1293679237⟩,⟨false,1299442288⟩⟩,
        ⟨⟨true,136483145⟩,⟨true,135765226⟩⟩, ⟨⟨false,14446719⟩,⟨false,14535600⟩⟩,
        ⟨⟨true,1563538⟩,⟨true,1552172⟩⟩, ⟨⟨false,168026⟩,⟨false,169938⟩⟩,
        ⟨⟨true,18820⟩,⟨true,18045⟩⟩, ⟨⟨false,1772⟩,⟨false,2427⟩⟩, ⟨⟨true,549⟩,⟨false,91⟩⟩], [
        ⟨⟨false,14459533769192⟩,⟨false,14473698382906⟩⟩,
        ⟨⟨true,1284259018199⟩,⟨true,1281749313042⟩⟩,
        ⟨⟨false,125176173095⟩,⟨false,125525478249⟩⟩,
        ⟨⟨true,12634425645⟩,⟨true,12588779817⟩⟩, ⟨⟨false,1300934734⟩,⟨false,1306720205⟩⟩,
        ⟨⟨true,137265922⟩,⟨true,136544926⟩⟩, ⟨⟨false,14531230⟩,⟨false,14620520⟩⟩,
        ⟨⟨true,1572814⟩,⟨true,1561394⟩⟩, ⟨⟨false,169042⟩,⟨false,170957⟩⟩,
        ⟨⟨true,18934⟩,⟨true,18156⟩⟩, ⟨⟨false,1785⟩,⟨false,2442⟩⟩, ⟨⟨true,550⟩,⟨false,91⟩⟩,
        ⟨⟨true,198⟩,⟨false,433⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14466384902782⟩,⟨false,14480556344216⟩⟩, [
        ⟨⟨false,14403837461205⟩,⟨false,14418033006993⟩⟩,
        ⟨⟨true,1277413520344⟩,⟨true,1274906059859⟩⟩,
        ⟨⟨false,124571794484⟩,⟨false,124920321535⟩⟩,
        ⟨⟨true,12562390740⟩,⟨true,12516884337⟩⟩, ⟨⟨false,1293982788⟩,⟨false,1299747235⟩⟩,
        ⟨⟨true,136458199⟩,⟨true,135740099⟩⟩, ⟨⟨false,14448754⟩,⟨false,14537697⟩⟩,
        ⟨⟨true,1563392⟩,⟨true,1551977⟩⟩, ⟨⟨false,168015⟩,⟨false,169976⟩⟩,
        ⟨⟨true,18836⟩,⟨true,18013⟩⟩, ⟨⟨false,1756⟩,⟨false,2459⟩⟩, ⟨⟨true,565⟩,⟨false,123⟩⟩], [
        ⟨⟨false,14466384902782⟩,⟨false,14480556344216⟩⟩,
        ⟨⟨true,1283702004109⟩,⟨true,1281191285631⟩⟩,
        ⟨⟨false,125221590721⟩,⟨false,125571018062⟩⟩,
        ⟨⟨true,12630711666⟩,⟨true,12585052426⟩⟩, ⟨⟨false,1301239318⟩,⟨false,1307026189⟩⟩,
        ⟨⟨true,137240892⟩,⟨true,136519714⟩⟩, ⟨⟨false,14533273⟩,⟨false,14622624⟩⟩,
        ⟨⟨true,1572668⟩,⟨true,1561199⟩⟩, ⟨⟨false,169031⟩,⟨false,170995⟩⟩,
        ⟨⟨true,18950⟩,⟨true,18124⟩⟩, ⟨⟨false,1769⟩,⟨false,2474⟩⟩, ⟨⟨true,566⟩,⟨false,123⟩⟩,
        ⟨⟨true,214⟩,⟨false,465⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14470236796516⟩,⟨false,14484412774825⟩⟩, [
        ⟨⟨false,14407671322432⟩,⟨false,14421871414079⟩⟩,
        ⟨⟨true,1277042793372⟩,⟨true,1274534621140⟩⟩,
        ⟨⟨false,124607717390⟩,⟨false,124956340421⟩⟩,
        ⟨⟨true,12558902711⟩,⟨true,12513384127⟩⟩, ⟨⟨false,1294322164⟩,⟨false,1300088098⟩⟩,
        ⟨⟨true,136425131⟩,⟨true,135706816⟩⟩, ⟨⟨false,14451964⟩,⟨false,14540973⟩⟩,
        ⟨⟨true,1563098⟩,⟨true,1551635⟩⟩, ⟨⟨false,168022⟩,⟨false,170031⟩⟩,
        ⟨⟨true,18852⟩,⟨true,17981⟩⟩, ⟨⟨false,1740⟩,⟨false,2491⟩⟩, ⟨⟨true,581⟩,⟨false,155⟩⟩], [
        ⟨⟨false,14470236796516⟩,⟨false,14484412774825⟩⟩,
        ⟨⟨true,1283329526158⟩,⟨true,1280818095467⟩⟩,
        ⟨⟨false,125257683998⟩,⟨false,125607207507⟩⟩,
        ⟨⟨true,12627207025⟩,⟨true,12581535572⟩⟩, ⟨⟨false,1301580318⟩,⟨false,1307368677⟩⟩,
        ⟨⟨true,137207665⟩,⟨true,136486272⟩⟩, ⟨⟨false,14536497⟩,⟨false,14625917⟩⟩,
        ⟨⟨true,1572374⟩,⟨true,1560855⟩⟩, ⟨⟨false,169038⟩,⟨false,171050⟩⟩,
        ⟨⟨true,18966⟩,⟨true,18092⟩⟩, ⟨⟨false,1753⟩,⟨false,2506⟩⟩, ⟨⟨true,582⟩,⟨false,155⟩⟩,
        ⟨⟨true,230⟩,⟨false,497⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14472383440901⟩,⟨false,14486562346481⟩⟩, [
        ⟨⟨false,14409804463295⟩,⟨false,14424007484407⟩⟩,
        ⟨⟨true,1276803512482⟩,⟨true,1274294851098⟩⟩,
        ⟨⟨false,124634600005⟩,⟨false,124983296387⟩⟩,
        ⟨⟨true,12555877844⟩,⟨true,12510348810⟩⟩, ⟨⟨false,1294663042⟩,⟨false,1300430437⟩⟩,
        ⟨⟨true,136386676⟩,⟨true,135668128⟩⟩, ⟨⟨false,14456291⟩,⟨false,14545373⟩⟩,
        ⟨⟨true,1562630⟩,⟨true,1551115⟩⟩, ⟨⟨false,168053⟩,⟨false,170112⟩⟩,
        ⟨⟨true,18868⟩,⟨true,17949⟩⟩, ⟨⟨false,1724⟩,⟨false,2523⟩⟩, ⟨⟨true,597⟩,⟨false,187⟩⟩], [
        ⟨⟨false,14472383440901⟩,⟨false,14486562346481⟩⟩,
        ⟨⟨true,1283088725796⟩,⟨true,1280576805142⟩⟩,
        ⟨⟨false,125284737857⟩,⟨false,125634334930⟩⟩,
        ⟨⟨true,12624162833⟩,⟨true,12578480886⟩⟩, ⟨⟨false,1301923383⟩,⟨false,1307713208⟩⟩,
        ⟨⟨true,137168963⟩,⟨true,136447333⟩⟩, ⟨⟨false,14540853⟩,⟨false,14630342⟩⟩,
        ⟨⟨true,1571902⟩,⟨true,1560333⟩⟩, ⟨⟨false,169071⟩,⟨false,171131⟩⟩,
        ⟨⟨true,18982⟩,⟨true,18060⟩⟩, ⟨⟨false,1737⟩,⟨false,2538⟩⟩, ⟨⟨true,598⟩,⟨false,187⟩⟩,
        ⟨⟨true,246⟩,⟨false,529⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,284694975049⟩,⟨true,274877906944⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,284694975049⟩,⟨true,274877906944⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z41B1
