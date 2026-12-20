import Discharge.CalEarly.P3Z63D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z63B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z63D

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

private def midA : Iv := ⟨⟨false,22591131190345⟩,⟨false,22593168539856⟩⟩
private def halfA : Iv := ⟨⟨false,4012185932739⟩,⟨false,4012249047306⟩⟩
private def midB : Iv := ⟨⟨false,30687686175750⟩,⟨false,30688736407789⟩⟩
private def halfB : Iv := ⟨⟨false,4083318820627⟩,⟨false,4084369052666⟩⟩
private def midDiff : Iv := ⟨⟨true,8096554985408⟩,⟨true,8095567867931⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138281391745⟩,⟨true,4138227867044⟩⟩,
    ⟨⟨false,132005494463⟩,⟨false,132006414841⟩⟩, ⟨⟨false,1175568994⟩,⟨false,1175659781⟩⟩,
    ⟨⟨true,13618332⟩,⟨true,13618211⟩⟩, ⟨⟨true,1043825⟩,⟨true,1043734⟩⟩,
    ⟨⟨false,10928⟩,⟨false,10931⟩⟩, ⟨⟨false,1353⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138228375020⟩,⟨false,4138280919650⟩⟩,
    ⟨⟨false,129730916115⟩,⟨false,129766904086⟩⟩, ⟨⟨false,1417149035⟩,⟨false,1417815674⟩⟩,
    ⟨⟨true,11714085⟩,⟨true,11701770⟩⟩, ⟨⟨true,1235612⟩,⟨true,1234373⟩⟩,
    ⟨⟨false,4701⟩,⟨false,4724⟩⟩, ⟨⟨false,1838⟩,⟨false,1846⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1815980474299⟩,⟨false,1816576682573⟩⟩, [
        ⟨⟨false,1804588502910⟩,⟨false,1805190287671⟩⟩,
        ⟨⟨true,202382976071⟩,⟨true,202220695083⟩⟩,
        ⟨⟨false,22691868376⟩,⟨false,22720952571⟩⟩, ⟨⟨true,2554322694⟩,⟨true,2549806474⟩⟩,
        ⟨⟨false,286900049⟩,⟨false,287551645⟩⟩, ⟨⟨true,32414573⟩,⟨true,32324631⟩⟩,
        ⟨⟨false,3646756⟩,⟨false,3658836⟩⟩, ⟨⟨true,413548⟩,⟨true,411936⟩⟩,
        ⟨⟨false,46580⟩,⟨false,46815⟩⟩, ⟨⟨true,5325⟩,⟨true,5255⟩⟩,
        ⟨⟨false,575⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1815980474299⟩,⟨false,1816576682573⟩⟩,
        ⟨⟨true,203663062961⟩,⟨true,203500781553⟩⟩,
        ⟨⟨false,22835902768⟩,⟨false,22865059022⟩⟩, ⟨⟨true,2570567389⟩,⟨true,2566034765⟩⟩,
        ⟨⟨false,288730893⟩,⟨false,289385297⟩⟩, ⟨⟨true,32621821⟩,⟨true,32531452⟩⟩,
        ⟨⟨false,3670155⟩,⟨false,3682288⟩⟩, ⟨⟨true,416207⟩,⟨true,414587⟩⟩,
        ⟨⟨false,46879⟩,⟨false,47118⟩⟩, ⟨⟨true,5362⟩,⟨true,5287⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3139404525807⟩,⟨false,3140384999175⟩⟩, [
        ⟨⟨false,3121713935383⟩,⟨false,3122704033457⟩⟩,
        ⟨⟨true,330962966972⟩,⟨true,330693644648⟩⟩,
        ⟨⟨false,35246147020⟩,⟨false,35292617176⟩⟩, ⟨⟨true,3785739651⟩,⟨true,3778826832⟩⟩,
        ⟨⟨false,407432429⟩,⟨false,408388844⟩⟩, ⟨⟨true,44293260⟩,⟨true,44166328⟩⟩,
        ⟨⟨false,4812147⟩,⟨false,4828608⟩⟩, ⟨⟨true,528954⟩,⟨true,526807⟩⟩,
        ⟨⟨false,57904⟩,⟨false,58237⟩⟩, ⟨⟨true,6477⟩,⟨true,6353⟩⟩,
        ⟨⟨false,664⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3139404525807⟩,⟨false,3140384999175⟩⟩,
        ⟨⟨true,332859624223⟩,⟨true,332590348790⟩⟩,
        ⟨⟨false,35450654763⟩,⟨false,35497227358⟩⟩, ⟨⟨true,3807932107⟩,⟨true,3800996374⟩⟩,
        ⟨⟨false,409847991⟩,⟨false,410808208⟩⟩, ⟨⟨true,44558287⟩,⟨true,44430793⟩⟩,
        ⟨⟨false,4841239⟩,⟨false,4857769⟩⟩, ⟨⟨true,532177⟩,⟨true,530022⟩⟩,
        ⟨⟨false,58257⟩,⟨false,58599⟩⟩, ⟨⟨true,6520⟩,⟨true,6391⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4095882485248⟩,⟨false,4097104419970⟩⟩, [
        ⟨⟨false,4074894430582⟩,⟨false,4076128747451⟩⟩,
        ⟨⟨true,410101328786⟩,⟨true,409761721954⟩⟩,
        ⟨⟨false,41821771129⟩,⟨false,41878365746⟩⟩, ⟨⟨true,4335186506⟩,⟨true,4327062746⟩⟩,
        ⟨⟨false,453254476⟩,⟨false,454343634⟩⟩, ⟨⟨true,48146277⟩,⟨true,48005485⟩⟩,
        ⟨⟨false,5134557⟩,⟨false,5152449⟩⟩, ⟨⟨true,556246⟩,⟨true,553933⟩⟩,
        ⟨⟨false,60171⟩,⟨false,60563⟩⟩, ⟨⟨true,6697⟩,⟨true,6522⟩⟩,
        ⟨⟨false,656⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4095882485248⟩,⟨false,4097104419970⟩⟩,
        ⟨⟨true,412272865218⟩,⟨true,411933350687⟩⟩,
        ⟨⟨false,42049257489⟩,⟨false,42105966570⟩⟩, ⟨⟨true,4359306588⟩,⟨true,4351157553⟩⟩,
        ⟨⟨false,455831732⟩,⟨false,456925007⟩⟩, ⟨⟨true,48424954⟩,⟨true,48283561⟩⟩,
        ⟨⟨false,5164795⟩,⟨false,5182763⟩⟩, ⟨⟨true,559569⟩,⟨true,557246⟩⟩,
        ⟨⟨false,60531⟩,⟨false,60934⟩⟩, ⟨⟨true,6741⟩,⟨true,6560⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4781432279858⟩,⟨false,4782801324692⟩⟩, [
        ⟨⟨false,4758838964744⟩,⟨false,4760222151376⟩⟩,
        ⟨⟨true,456856552581⟩,⟨true,456470873583⟩⟩,
        ⟨⟨false,45023867619⟩,⟨false,45086164973⟩⟩, ⟨⟨true,4556096661⟩,⟨true,4547399642⟩⟩,
        ⟨⟨false,468471255⟩,⟨false,469612921⟩⟩, ⟨⟨true,49205478⟩,⟨true,49060098⟩⟩,
        ⟨⟨false,5207884⟩,⟨false,5226193⟩⟩, ⟨⟨true,561418⟩,⟨true,559029⟩⟩,
        ⟨⟨false,60504⟩,⟨false,60949⟩⟩, ⟨⟨true,6746⟩,⟨true,6523⟩⟩,
        ⟨⟨false,640⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4781432279858⟩,⟨false,4782801324692⟩⟩,
        ⟨⟨true,459138517963⟩,⟨true,458752961191⟩⟩,
        ⟨⟨false,45258982475⟩,⟨false,45321398716⟩⟩, ⟨⟨true,4580746224⟩,⟨true,4572023162⟩⟩,
        ⟨⟨false,471085282⟩,⟨false,472231153⟩⟩, ⟨⟨true,49486731⟩,⟨true,49340739⟩⟩,
        ⟨⟨false,5238301⟩,⟨false,5256687⟩⟩, ⟨⟨true,564752⟩,⟨true,562354⟩⟩,
        ⟨⟨false,60866⟩,⟨false,61321⟩⟩, ⟨⟨true,6790⟩,⟨true,6561⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5268726361911⟩,⟨false,5270181547030⟩⟩, [
        ⟨⟨false,5245428774471⟩,⟨false,5246899139190⟩⟩,
        ⟨⟨true,482951720295⟩,⟨true,482535820213⟩⟩,
        ⟨⟨false,46428801914⟩,⟨false,46494161318⟩⟩, ⟨⟨true,4632531106⟩,⟨true,4623587246⟩⟩,
        ⟨⟨false,472626995⟩,⟨false,473786731⟩⟩, ⟨⟨true,49434697⟩,⟨true,49288036⟩⟩,
        ⟨⟨false,5220438⟩,⟨false,5238865⟩⟩, ⟨⟨true,562143⟩,⟨true,559702⟩⟩,
        ⟨⟨false,60519⟩,⟨false,61012⟩⟩, ⟨⟨true,6778⟩,⟨true,6507⟩⟩,
        ⟨⟨false,624⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5268726361911⟩,⟨false,5270181547030⟩⟩,
        ⟨⟨true,485271862065⟩,⟨true,484856099561⟩⟩,
        ⟨⟨false,46665999996⟩,⟨false,46731479757⟩⟩, ⟨⟨true,4657295150⟩,⟨true,4648325037⟩⟩,
        ⟨⟨false,475247326⟩,⟨false,476411284⟩⟩, ⟨⟨true,49716303⟩,⟨true,49569029⟩⟩,
        ⟨⟨false,5250872⟩,⟨false,5269377⟩⟩, ⟨⟨true,565479⟩,⟨true,563027⟩⟩,
        ⟨⟨false,60881⟩,⟨false,61384⟩⟩, ⟨⟨true,6822⟩,⟨true,6545⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5612230016816⟩,⟨false,5613732950693⟩⟩, [
        ⟨⟨false,5588670591414⟩,⟨false,5590189252971⟩⟩,
        ⟨⟨true,496279322773⟩,⟨true,495843523141⟩⟩,
        ⟨⟨false,46950959712⟩,⟨false,47017842390⟩⟩, ⟨⟨true,4653344978⟩,⟨true,4644309779⟩⟩,
        ⟨⟨false,473458222⟩,⟨false,474622943⟩⟩, ⟨⟨true,49468641⟩,⟨true,49321699⟩⟩,
        ⟨⟨false,5221791⟩,⟨false,5240279⟩⟩, ⟨⟨true,562224⟩,⟨true,559734⟩⟩,
        ⟨⟨false,60503⟩,⟨false,61044⟩⟩, ⟨⟨true,6810⟩,⟨true,6491⟩⟩,
        ⟨⟨false,608⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5612230016816⟩,⟨false,5613732950693⟩⟩,
        ⟨⟨true,498609849903⟩,⟨true,498174193753⟩⟩,
        ⟨⟨false,47188574610⟩,⟨false,47255578076⟩⟩, ⟨⟨true,4678125958⟩,⟨true,4669064455⟩⟩,
        ⟨⟨false,476079246⟩,⟨false,477248190⟩⟩, ⟨⟨true,49750279⟩,⟨true,49602718⟩⟩,
        ⟨⟨false,5252227⟩,⟨false,5270792⟩⟩, ⟨⟨true,565560⟩,⟨true,563059⟩⟩,
        ⟨⟨false,60865⟩,⟨false,61416⟩⟩, ⟨⟨true,6854⟩,⟨true,6529⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5852367348148⟩,⟨false,5853894604213⟩⟩, [
        ⟨⟨false,5828736836994⟩,⟨false,5830280058224⟩⟩,
        ⟨⟨true,502031641577⟩,⟨true,501582645411⟩⟩,
        ⟨⟨false,47092543256⟩,⟨false,47160080005⟩⟩, ⟨⟨true,4656962185⟩,⟨true,4647901590⟩⟩,
        ⟨⟨false,473551557⟩,⟨false,474717209⟩⟩, ⟨⟨true,49471169⟩,⟨true,49324156⟩⟩,
        ⟨⟨false,5221834⟩,⟨false,5240370⟩⟩, ⟨⟨true,562256⟩,⟨true,559718⟩⟩,
        ⟨⟨false,60487⟩,⟨false,61076⟩⟩, ⟨⟨true,6842⟩,⟨true,6475⟩⟩,
        ⟨⟨false,592⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5852367348148⟩,⟨false,5853894604213⟩⟩,
        ⟨⟨true,504363970597⟩,⟨true,503915119250⟩⟩,
        ⟨⟨false,47330205015⟩,⟨false,47397862647⟩⟩, ⟨⟨true,4681744415⟩,⟨true,4672657509⟩⟩,
        ⟨⟨false,476172613⟩,⟨false,477342492⟩⟩, ⟨⟨true,49752808⟩,⟨true,49605175⟩⟩,
        ⟨⟨false,5252270⟩,⟨false,5270883⟩⟩, ⟨⟨true,565592⟩,⟨true,563043⟩⟩,
        ⟨⟨false,60849⟩,⟨false,61448⟩⟩, ⟨⟨true,6886⟩,⟨true,6513⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6018852723365⟩,⟨false,6020390569700⟩⟩, [
        ⟨⟨false,5995213901472⟩,⟨false,5996767768751⟩⟩,
        ⟨⟨true,503534511129⟩,⟨true,503076675226⟩⟩,
        ⟨⟨false,47109016471⟩,⟨false,47176736917⟩⟩, ⟨⟨true,4657166647⟩,⟨true,4648102680⟩⟩,
        ⟨⟨false,473554141⟩,⟨false,474719888⟩⟩, ⟨⟨true,49471232⟩,⟨true,49324170⟩⟩,
        ⟨⟨false,5221818⟩,⟨false,5240402⟩⟩, ⟨⟨true,562288⟩,⟨true,559702⟩⟩,
        ⟨⟨false,60471⟩,⟨false,61108⟩⟩, ⟨⟨true,6874⟩,⟨true,6459⟩⟩,
        ⟨⟨false,576⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6018852723365⟩,⟨false,6020390569700⟩⟩,
        ⟨⟨true,505866941541⟩,⟨true,505409250454⟩⟩,
        ⟨⟨false,47346679543⟩,⟨false,47414520878⟩⟩, ⟨⟨true,4681948894⟩,⟨true,4672858617⟩⟩,
        ⟨⟨false,476175197⟩,⟨false,477345171⟩⟩, ⟨⟨true,49752871⟩,⟨true,49605189⟩⟩,
        ⟨⟨false,5252254⟩,⟨false,5270915⟩⟩, ⟨⟨true,565624⟩,⟨true,563027⟩⟩,
        ⟨⟨false,60833⟩,⟨false,61480⟩⟩, ⟨⟨true,6918⟩,⟨true,6497⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6133317666962⟩,⟨false,6134862752592⟩⟩, [
        ⟨⟨false,6109675704049⟩,⟨false,6111236838995⟩⟩,
        ⟨⟨true,502850877493⟩,⟨true,502387035422⟩⟩,
        ⟨⟨false,47115229470⟩,⟨false,47183030935⟩⟩, ⟨⟨true,4657102911⟩,⟨true,4648037713⟩⟩,
        ⟨⟨false,473554824⟩,⟨false,474720631⟩⟩, ⟨⟨true,49471245⟩,⟨true,49324135⟩⟩,
        ⟨⟨false,5221802⟩,⟨false,5240434⟩⟩, ⟨⟨true,562305⟩,⟨true,559671⟩⟩,
        ⟨⟨false,60455⟩,⟨false,61140⟩⟩, ⟨⟨true,6891⟩,⟨true,6428⟩⟩,
        ⟨⟨false,560⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6133317666962⟩,⟨false,6134862752592⟩⟩,
        ⟨⟨true,505183275588⟩,⟨true,504719578614⟩⟩,
        ⟨⟨false,47352892898⟩,⟨false,47420815249⟩⟩, ⟨⟨true,4681885154⟩,⟨true,4672793644⟩⟩,
        ⟨⟨false,476175880⟩,⟨false,477345914⟩⟩, ⟨⟨true,49752884⟩,⟨true,49605154⟩⟩,
        ⟨⟨false,5252238⟩,⟨false,5270947⟩⟩, ⟨⟨true,565641⟩,⟨true,562996⟩⟩,
        ⟨⟨false,60817⟩,⟨false,61512⟩⟩, ⟨⟨true,6935⟩,⟨true,6466⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6211363154579⟩,⟨false,6212916457828⟩⟩, [
        ⟨⟨false,6187703103817⟩,⟨false,6189272535663⟩⟩,
        ⟨⟨true,501209245738⟩,⟨true,500741258608⟩⟩,
        ⟨⟨false,47151238216⟩,⟨false,47219205340⟩⟩, ⟨⟨true,4656282855⟩,⟨true,4647211863⟩⟩,
        ⟨⟨false,473574113⟩,⟨false,474740130⟩⟩, ⟨⟨true,49470801⟩,⟨true,49323640⟩⟩,
        ⟨⟨false,5221792⟩,⟨false,5240472⟩⟩, ⟨⟨true,562321⟩,⟨true,559639⟩⟩,
        ⟨⟨false,60439⟩,⟨false,61172⟩⟩, ⟨⟨true,6907⟩,⟨true,6396⟩⟩,
        ⟨⟨false,544⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6211363154579⟩,⟨false,6212916457828⟩⟩,
        ⟨⟨true,503541231771⟩,⟨true,503073390796⟩⟩,
        ⟨⟨false,47388911344⟩,⟨false,47456999349⟩⟩, ⟨⟨true,4681064864⟩,⟨true,4671967558⟩⟩,
        ⟨⟨false,476195174⟩,⟨false,477365419⟩⟩, ⟨⟨true,49752440⟩,⟨true,49604659⟩⟩,
        ⟨⟨false,5252228⟩,⟨false,5270985⟩⟩, ⟨⟨true,565657⟩,⟨true,562964⟩⟩,
        ⟨⟨false,60801⟩,⟨false,61544⟩⟩, ⟨⟨true,6951⟩,⟨true,6434⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6264136075237⟩,⟨false,6265697170461⟩⟩, [
        ⟨⟨false,6240440914920⟩,⟨false,6242018230851⟩⟩,
        ⟨⟨true,499301619883⟩,⟨true,498830735181⟩⟩,
        ⟨⟨false,47221241275⟩,⟨false,47289407017⟩⟩, ⟨⟨true,4653677785⟩,⟨true,4644595951⟩⟩,
        ⟨⟨false,473672341⟩,⟨false,474838947⟩⟩, ⟨⟨true,49467072⟩,⟨true,49319838⟩⟩,
        ⟨⟨false,5221913⟩,⟨false,5240641⟩⟩, ⟨⟨true,562337⟩,⟨true,559607⟩⟩,
        ⟨⟨false,60423⟩,⟨false,61204⟩⟩, ⟨⟨true,6923⟩,⟨true,6364⟩⟩,
        ⟨⟨false,528⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6264136075237⟩,⟨false,6265697170461⟩⟩,
        ⟨⟨true,501632299354⟩,⟨true,501161562500⟩⟩,
        ⟨⟨false,47458963687⟩,⟨false,47527250299⟩⟩, ⟨⟨true,4678457913⟩,⟨true,4669349762⟩⟩,
        ⟨⟨false,476293476⟩,⟨false,477464312⟩⟩, ⟨⟨true,49748707⟩,⟨true,49600854⟩⟩,
        ⟨⟨false,5252349⟩,⟨false,5271154⟩⟩, ⟨⟨true,565673⟩,⟨true,562932⟩⟩,
        ⟨⟨false,60785⟩,⟨false,61576⟩⟩, ⟨⟨true,6967⟩,⟨true,6402⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6299524602865⟩,⟨false,6301092433218⟩⟩, [
        ⟨⟨false,6275782350861⟩,⟨false,6277366486919⟩⟩,
        ⟨⟨true,497486128199⟩,⟨true,497013195451⟩⟩,
        ⟨⟨false,47315176830⟩,⟨false,47383539474⟩⟩, ⟨⟨true,4648782466⟩,⟨true,4639685905⟩⟩,
        ⟨⟨false,473929230⟩,⟨false,475096885⟩⟩, ⟨⟨true,49453521⟩,⟨true,49306174⟩⟩,
        ⟨⟨false,5222610⟩,⟨false,5241390⟩⟩, ⟨⟨true,562322⟩,⟨true,559544⟩⟩,
        ⟨⟨false,60407⟩,⟨false,61236⟩⟩, ⟨⟨true,6939⟩,⟨true,6332⟩⟩,
        ⟨⟨false,512⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6299524602865⟩,⟨false,6301092433218⟩⟩,
        ⟨⟨true,499814353653⟩,⟨true,499341570707⟩⟩,
        ⟨⟨false,47553028035⟩,⟨false,47621511556⟩⟩, ⟨⟨true,4673555790⟩,⟨true,4664432905⟩⟩,
        ⟨⟨false,476550728⟩,⟨false,477722612⟩⟩, ⟨⟨true,49735134⟩,⟨true,49587170⟩⟩,
        ⟨⟨false,5253047⟩,⟨false,5271903⟩⟩, ⟨⟨true,565658⟩,⟨true,562869⟩⟩,
        ⟨⟨false,60769⟩,⟨false,61608⟩⟩, ⟨⟨true,6983⟩,⟨true,6370⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6323058935519⟩,⟨false,6324632256390⟩⟩, [
        ⟨⟨false,6299264191257⟩,⟨false,6300853887341⟩⟩,
        ⟨⟨true,495921462797⟩,⟨true,495447070354⟩⟩,
        ⟨⟨false,47419884036⟩,⟨false,47488424249⟩⟩, ⟨⟨true,4641745058⟩,⟨true,4632631428⟩⟩,
        ⟨⟨false,474404233⟩,⟨false,475573411⟩⟩, ⟨⟨true,49421346⟩,⟨true,49273830⟩⟩,
        ⟨⟨false,5224777⟩,⟨false,5243617⟩⟩, ⟨⟨true,562195⟩,⟨true,559369⟩⟩,
        ⟨⟨false,60393⟩,⟨false,61270⟩⟩, ⟨⟨true,6955⟩,⟨true,6300⟩⟩,
        ⟨⟨false,496⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6323058935519⟩,⟨false,6324632256390⟩⟩,
        ⟨⟨true,498246160320⟩,⟨true,497771919530⟩⟩,
        ⟨⟨false,47657973380⟩,⟨false,47726634508⟩⟩, ⟨⟨true,4666502238⟩,⟨true,4657362275⟩⟩,
        ⟨⟨false,477026829⟩,⟨false,478200238⟩⟩, ⟨⟨true,49702884⟩,⟨true,49554749⟩⟩,
        ⟨⟨false,5255219⟩,⟨false,5274131⟩⟩, ⟨⟨true,565531⟩,⟨true,562694⟩⟩,
        ⟨⟨false,60755⟩,⟨false,61642⟩⟩, ⟨⟨true,6999⟩,⟨true,6338⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6338580279058⟩,⟨false,6340157892950⟩⟩, [
        ⟨⟨false,6314733277549⟩,⟨false,6316327318922⟩⟩,
        ⟨⟨true,494653622488⟩,⟨true,494178174141⟩⟩,
        ⟨⟨false,47524092545⟩,⟨false,47592784280⟩⟩, ⟨⟨true,4633154970⟩,⟨true,4624023630⟩⟩,
        ⟨⟨false,475114360⟩,⟨false,476285445⟩⟩, ⟨⟨true,49362495⟩,⟨true,49214743⟩⟩,
        ⟨⟨false,5229647⟩,⟨false,5248555⟩⟩, ⟨⟨true,561809⟩,⟨true,558934⟩⟩,
        ⟨⟨false,60403⟩,⟨false,61329⟩⟩, ⟨⟨true,6971⟩,⟨true,6268⟩⟩,
        ⟨⟨false,480⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6338580279058⟩,⟨false,6340157892950⟩⟩,
        ⟨⟨true,496974012305⟩,⟨true,496498717326⟩⟩,
        ⟨⟨false,47762538004⟩,⟨false,47831350733⟩⟩, ⟨⟨true,4657882621⟩,⟨true,4648724933⟩⟩,
        ⟨⟨false,477739411⟩,⟨false,478914730⟩⟩, ⟨⟨true,49643828⟩,⟨true,49495457⟩⟩,
        ⟨⟨false,5260107⟩,⟨false,5279086⟩⟩, ⟨⟨true,565144⟩,⟨true,562258⟩⟩,
        ⟨⟨false,60765⟩,⟨false,61701⟩⟩, ⟨⟨true,7015⟩,⟨true,6306⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6348732119052⟩,⟨false,6350312983443⟩⟩, [
        ⟨⟨false,6324836979749⟩,⟨false,6326434308328⟩⟩,
        ⟨⟨true,493670039386⟩,⟨true,493193813875⟩⟩,
        ⟨⟨false,47620038803⟩,⟨false,47688855197⟩⟩, ⟨⟨true,4623776348⟩,⟨true,4614627933⟩⟩,
        ⟨⟨false,476032999⟩,⟨false,477206235⟩⟩, ⟨⟨true,49272351⟩,⟨true,49124298⟩⟩,
        ⟨⟨false,5238491⟩,⟨false,5257477⟩⟩, ⟨⟨true,560960⟩,⟨true,558033⟩⟩,
        ⟨⟨false,60465⟩,⟨false,61439⟩⟩, ⟨⟨true,6987⟩,⟨true,6236⟩⟩,
        ⟨⟨false,464⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6348732119052⟩,⟨false,6350312983443⟩⟩,
        ⟨⟨true,495985723692⟩,⟨true,495509652805⟩⟩,
        ⟨⟨false,47858945165⟩,⟨false,47927882689⟩⟩, ⟨⟨true,4648458759⟩,⟨true,4639283960⟩⟩,
        ⟨⟨false,478662500⟩,⟨false,479839976⟩⟩, ⟨⟨true,49553245⟩,⟨true,49404572⟩⟩,
        ⟨⟨false,5268995⟩,⟨false,5288052⟩⟩, ⟨⟨true,564290⟩,⟨true,561355⟩⟩,
        ⟨⟨false,60827⟩,⟨false,61812⟩⟩, ⟨⟨true,7031⟩,⟨true,6274⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6355317004804⟩,⟨false,6356900266750⟩⟩, [
        ⟨⟨false,6331380004018⟩,⟨false,6332979754274⟩⟩,
        ⟨⟨true,492931984708⟩,⟨true,492455189691⟩⟩,
        ⟨⟨false,47703419622⟩,⟨false,47772335808⟩⟩, ⟨⟨true,4614342027⟩,⟨true,4605178014⟩⟩,
        ⟨⟨false,477102112⟩,⟨false,478277628⟩⟩, ⟨⟨true,49151026⟩,⟨true,49002623⟩⟩,
        ⟨⟨false,5252262⟩,⟨false,5271334⟩⟩, ⟨⟨true,559414⟩,⟨true,556431⟩⟩,
        ⟨⟨false,60620⟩,⟨false,61643⟩⟩, ⟨⟨true,6991⟩,⟨true,6191⟩⟩,
        ⟨⟨false,448⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6355317004804⟩,⟨false,6356900266750⟩⟩,
        ⟨⟨true,495242932381⟩,⟨true,494766292698⟩⟩,
        ⟨⟨false,47942862751⟩,⟨false,48011900245⟩⟩, ⟨⟨true,4638963517⟩,⟨true,4629773069⟩⟩,
        ⟨⟨false,479738540⟩,⟨false,480918301⟩⟩, ⟨⟨true,49431133⟩,⟨true,49282107⟩⟩,
        ⟨⟨false,5282854⟩,⟨false,5301999⟩⟩, ⟨⟨true,562733⟩,⟨true,559747⟩⟩,
        ⟨⟨false,60983⟩,⟨false,62016⟩⟩, ⟨⟨true,7034⟩,⟨true,6229⟩⟩,
        ⟨⟨false,450⟩,⟨false,1224⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5301593978320⟩,⟨false,5307979563764⟩⟩, [
        ⟨⟨false,5269436097343⟩,⟨false,5275826204369⟩⟩,
        ⟨⟨true,581604126513⟩,⟨true,580459580771⟩⟩,
        ⟨⟨false,64027172218⟩,⟨false,64202703450⟩⟩, ⟨⟨true,7096794208⟩,⟨true,7071887306⟩⟩,
        ⟨⟨false,782128911⟩,⟨false,785502450⟩⟩, ⟨⟨true,87056646⟩,⟨true,86613546⟩⟩,
        ⟨⟨false,9603927⟩,⟨false,9660908⟩⟩, ⟨⟨true,1073475⟩,⟨true,1066234⟩⟩,
        ⟨⟨false,118505⟩,⟨false,119443⟩⟩, ⟨⟨true,13324⟩,⟨true,13170⟩⟩,
        ⟨⟨false,1445⟩,⟨false,1510⟩⟩, ⟨⟨true,191⟩,⟨true,136⟩⟩], [
        ⟨⟨false,5301593978320⟩,⟨false,5307979563764⟩⟩,
        ⟨⟨true,585158302156⟩,⟨true,584011489746⟩⟩,
        ⟨⟨false,64420005482⟩,⟨false,64596097472⟩⟩, ⟨⟨true,7140394111⟩,⟨true,7115390312⟩⟩,
        ⟨⟨false,786952681⟩,⟨false,790340874⟩⟩, ⟨⟨true,87594267⟩,⟨true,87149098⟩⟩,
        ⟨⟨false,9663464⟩,⟨false,9720714⟩⟩, ⟨⟨true,1080139⟩,⟨true,1072859⟩⟩,
        ⟨⟨false,119244⟩,⟨false,120185⟩⟩, ⟨⟨true,13407⟩,⟨true,13253⟩⟩,
        ⟨⟨false,1452⟩,⟨false,1519⟩⟩, ⟨⟨true,191⟩,⟨true,137⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8656514487279⟩,⟨false,8666442780627⟩⟩, [
        ⟨⟨false,8608883398431⟩,⟨false,8618822300187⟩⟩,
        ⟨⟨true,902769749865⟩,⟨true,901019543329⟩⟩,
        ⟨⟨false,94853533157⟩,⟨false,95113215774⟩⟩, ⟨⟨true,10077079114⟩,⟨true,10041528235⟩⟩,
        ⟨⟨false,1068707175⟩,⟨false,1073356801⟩⟩, ⟨⟨true,114907537⟩,⟨true,114316591⟩⟩,
        ⟨⟨false,12286436⟩,⟨false,12360171⟩⟩, ⟨⟨true,1335534⟩,⟨true,1326399⟩⟩,
        ⟨⟨false,143764⟩,⟨false,144940⟩⟩, ⟨⟨true,15831⟩,⟨true,15604⟩⟩,
        ⟨⟨false,1660⟩,⟨false,1777⟩⟩, ⟨⟨true,240⟩,⟨true,134⟩⟩], [
        ⟨⟨false,8656514487279⟩,⟨false,8666442780627⟩⟩,
        ⟨⟨true,907815224950⟩,⟨true,906062066792⟩⟩,
        ⟨⟨false,95390215805⟩,⟨false,95650649927⟩⟩, ⟨⟨true,10134615496⟩,⟨true,10098937041⟩⟩,
        ⟨⟨false,1074877470⟩,⟨false,1079545933⟩⟩, ⟨⟨true,115576285⟩,⟨true,114982744⟩⟩,
        ⟨⟨false,12358660⟩,⟨false,12432726⟩⟩, ⟨⟨true,1343439⟩,⟨true,1334256⟩⟩,
        ⟨⟨false,144623⟩,⟨false,145804⟩⟩, ⟨⟨true,15926⟩,⟨true,15700⟩⟩,
        ⟨⟨false,1668⟩,⟨false,1788⟩⟩, ⟨⟨true,240⟩,⟨true,135⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10761339841461⟩,⟨false,10773178375292⟩⟩, [
        ⟨⟨false,10706658224958⟩,⟨false,10718512199267⟩⟩,
        ⟨⟨true,1074566680654⟩,⟨true,1072502139549⟩⟩,
        ⟨⟨false,108906441102⟩,⟨false,109205073933⟩⟩,
        ⟨⟨true,11235847549⟩,⟨true,11195991584⟩⟩, ⟨⟨false,1163776824⟩,⟨false,1168873829⟩⟩,
        ⟨⟨true,122799755⟩,⟨true,122164035⟩⟩, ⟨⟨false,12935673⟩,⟨false,13013807⟩⟩,
        ⟨⟨true,1389806⟩,⟨true,1380216⟩⟩, ⟨⟨false,148217⟩,⟨false,149475⟩⟩,
        ⟨⟨true,16232⟩,⟨true,15952⟩⟩, ⟨⟨false,1665⟩,⟨false,1834⟩⟩, ⟨⟨true,272⟩,⟨true,118⟩⟩], [
        ⟨⟨false,10761339841461⟩,⟨false,10773178375292⟩⟩,
        ⟨⟨true,1080191526257⟩,⟨true,1078123876390⟩⟩,
        ⟨⟨false,109490822118⟩,⟨false,109790265894⟩⟩,
        ⟨⟨true,11297330006⟩,⟨true,11257337648⟩⟩, ⟨⟨false,1170272872⟩,⟨false,1175389771⟩⟩,
        ⟨⟨true,123495629⟩,⟨true,122857201⟩⟩, ⟨⟨false,13010145⟩,⟨false,13088619⟩⟩,
        ⟨⟨true,1397900⟩,⟨true,1388262⟩⟩, ⟨⟨false,149091⟩,⟨false,150355⟩⟩,
        ⟨⟨true,16327⟩,⟨true,16050⟩⟩, ⟨⟨false,1673⟩,⟨false,1845⟩⟩, ⟨⟨true,272⟩,⟨true,119⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12070545757734⟩,⟨false,12083378244577⟩⟩, [
        ⟨⟨false,12012875493578⟩,⟨false,12025726549022⟩⟩,
        ⟨⟨true,1162786088688⟩,⟨true,1160561081423⟩⟩,
        ⟨⟨false,114865032272⟩,⟨false,115180989474⟩⟩,
        ⟨⟨true,11642134928⟩,⟨true,11600652507⟩⟩, ⟨⟨false,1191355666⟩,⟨false,1196594950⟩⟩,
        ⟨⟨true,124697748⟩,⟨true,124050069⟩⟩, ⟨⟨false,13065068⟩,⟨false,13144207⟩⟩,
        ⟨⟨true,1398810⟩,⟨true,1389104⟩⟩, ⟨⟨false,148807⟩,⟨false,150119⟩⟩,
        ⟨⟨true,16299⟩,⟨true,15970⟩⟩, ⟨⟨false,1649⟩,⟨false,1866⟩⟩, ⟨⟨true,304⟩,⟨true,102⟩⟩], [
        ⟨⟨false,12070545757734⟩,⟨false,12083378244577⟩⟩,
        ⟨⟨true,1168613914446⟩,⟨true,1166385784964⟩⟩,
        ⟨⟨false,115463246161⟩,⟨false,115780030974⟩⟩,
        ⟨⟨true,11704565627⟩,⟨true,11662944574⟩⟩, ⟨⟨false,1197916624⟩,⟨false,1203176035⟩⟩,
        ⟨⟨true,125398112⟩,⟨true,124747705⟩⟩, ⟨⟨false,13139847⟩,⟨false,13219332⟩⟩,
        ⟨⟨true,1406929⟩,⟨true,1397172⟩⟩, ⟨⟨false,149684⟩,⟨false,151002⟩⟩,
        ⟨⟨true,16394⟩,⟨true,16068⟩⟩, ⟨⟨false,1657⟩,⟨false,1877⟩⟩, ⟨⟨true,304⟩,⟨true,103⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12877888436944⟩,⟨false,12891214148548⟩⟩, [
        ⟨⟨false,12819075328121⟩,⟨false,12832421345540⟩⟩,
        ⟨⟨true,1205597810434⟩,⟨true,1203292109250⟩⟩,
        ⟨⟨false,117143682560⟩,⟨false,117466938269⟩⟩,
        ⟨⟨true,11764917896⟩,⟨true,11722878334⟩⟩, ⟨⟨false,1197948950⟩,⟨false,1203227523⟩⟩,
        ⟨⟨true,125058002⟩,⟨true,124407645⟩⟩, ⟨⟨false,13084545⟩,⟨false,13163890⟩⟩,
        ⟨⟨true,1399912⟩,⟨true,1390148⟩⟩, ⟨⟨false,148842⟩,⟨false,150204⟩⟩,
        ⟨⟨true,16331⟩,⟨true,15954⟩⟩, ⟨⟨false,1633⟩,⟨false,1898⟩⟩, ⟨⟨true,336⟩,⟨true,86⟩⟩], [
        ⟨⟨false,12877888436944⟩,⟨false,12891214148548⟩⟩,
        ⟨⟨true,1211486928296⟩,⟨true,1209178114608⟩⟩,
        ⟨⟨false,117745203298⟩,⟨false,118069290722⟩⟩,
        ⟨⟨true,11827528428⟩,⟨true,11785349751⟩⟩, ⟨⟨false,1204519683⟩,⟨false,1209818426⟩⟩,
        ⟨⟨true,125758906⟩,⟨true,125105815⟩⟩, ⟨⟨false,13159352⟩,⟨false,13239042⟩⟩,
        ⟨⟨true,1408033⟩,⟨true,1398218⟩⟩, ⟨⟨false,149719⟩,⟨false,151087⟩⟩,
        ⟨⟨true,16426⟩,⟨true,16052⟩⟩, ⟨⟨false,1641⟩,⟨false,1909⟩⟩, ⟨⟨true,336⟩,⟨true,87⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13371477948212⟩,⟨false,13385032051122⟩⟩, [
        ⟨⟨false,13312293610275⟩,⟨false,13325868843846⟩⟩,
        ⟨⟨true,1224631220369⟩,⟨true,1222285285778⟩⟩,
        ⟨⟨false,117883604906⟩,⟨false,118209701369⟩⟩,
        ⟨⟨true,11794225298⟩,⟨true,11752021691⟩⟩, ⟨⟨false,1199108657⟩,⟨false,1204395940⟩⟩,
        ⟨⟨true,125105048⟩,⟨true,124454219⟩⟩, ⟨⟨false,13086409⟩,⟨false,13165823⟩⟩,
        ⟨⟨true,1400013⟩,⟨true,1390201⟩⟩, ⟨⟨false,148826⟩,⟨false,150236⟩⟩,
        ⟨⟨true,16363⟩,⟨true,15938⟩⟩, ⟨⟨false,1617⟩,⟨false,1930⟩⟩, ⟨⟨true,368⟩,⟨true,70⟩⟩], [
        ⟨⟨false,13371477948212⟩,⟨false,13385032051122⟩⟩,
        ⟨⟨true,1230534953756⟩,⟨true,1228185912614⟩⟩,
        ⟨⟨false,118485707484⟩,⟨false,118812636512⟩⟩,
        ⟨⟨true,11856859283⟩,⟨true,11814516483⟩⟩, ⟨⟨false,1205680334⟩,⟨false,1210987797⟩⟩,
        ⟨⟨true,125805987⟩,⟨true,125152430⟩⟩, ⟨⟨false,13161220⟩,⟨false,13240977⟩⟩,
        ⟨⟨true,1408134⟩,⟨true,1398271⟩⟩, ⟨⟨false,149703⟩,⟨false,151119⟩⟩,
        ⟨⟨true,16458⟩,⟨true,16036⟩⟩, ⟨⟨false,1625⟩,⟨false,1941⟩⟩, ⟨⟨true,368⟩,⟨true,71⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13670657557511⟩,⟨false,13684305775466⟩⟩, [
        ⟨⟨false,13611384543944⟩,⟨false,13625054203899⟩⟩,
        ⟨⟨true,1231809347141⟩,⟨true,1229443277144⟩⟩,
        ⟨⟨false,118060136263⟩,⟨false,118387191788⟩⟩,
        ⟨⟨true,11798732759⟩,⟨true,11756492568⟩⟩, ⟨⟨false,1199224502⟩,⟨false,1204513096⟩⟩,
        ⟨⟨true,125108173⟩,⟨true,124457261⟩⟩, ⟨⟨false,13086468⟩,⟨false,13165931⟩⟩,
        ⟨⟨true,1400045⟩,⟨true,1390185⟩⟩, ⟨⟨false,148810⟩,⟨false,150268⟩⟩,
        ⟨⟨true,16395⟩,⟨true,15922⟩⟩, ⟨⟨false,1601⟩,⟨false,1962⟩⟩, ⟨⟨true,400⟩,⟨true,54⟩⟩], [
        ⟨⟨false,13670657557511⟩,⟨false,13684305775466⟩⟩,
        ⟨⟨true,1237715324774⟩,⟨true,1235346149648⟩⟩,
        ⟨⟨false,118662297034⟩,⟨false,118990185259⟩⟩,
        ⟨⟨true,11861368292⟩,⟨true,11818988895⟩⟩, ⟨⟨false,1205796220⟩,⟨false,1211104992⟩⟩,
        ⟨⟨true,125809113⟩,⟨true,125155472⟩⟩, ⟨⟨false,13161279⟩,⟨false,13241085⟩⟩,
        ⟨⟨true,1408166⟩,⟨true,1398255⟩⟩, ⟨⟨false,149687⟩,⟨false,151151⟩⟩,
        ⟨⟨true,16490⟩,⟨true,16020⟩⟩, ⟨⟨false,1609⟩,⟨false,1973⟩⟩, ⟨⟨true,400⟩,⟨true,55⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13850443659020⟩,⟨false,13864121813101⟩⟩, [
        ⟨⟨false,13791161239640⟩,⟨false,13804860899609⟩⟩,
        ⟨⟨true,1233487071228⟩,⟨true,1231110688063⟩⟩,
        ⟨⟨false,118078774183⟩,⟨false,118406047891⟩⟩,
        ⟨⟨true,11798966051⟩,⟨true,11756721831⟩⟩, ⟨⟨false,1199227463⟩,⟨false,1204516165⟩⟩,
        ⟨⟨true,125108242⟩,⟨true,124457280⟩⟩, ⟨⟨false,13086452⟩,⟨false,13165963⟩⟩,
        ⟨⟨true,1400077⟩,⟨true,1390169⟩⟩, ⟨⟨false,148794⟩,⟨false,150300⟩⟩,
        ⟨⟨true,16427⟩,⟨true,15906⟩⟩, ⟨⟨false,1585⟩,⟨false,1994⟩⟩, ⟨⟨true,432⟩,⟨true,38⟩⟩], [
        ⟨⟨false,13850443659020⟩,⟨false,13864121813101⟩⟩,
        ⟨⟨true,1239393164511⟩,⟨true,1237013676204⟩⟩,
        ⟨⟨false,118680936453⟩,⟨false,119009042874⟩⟩,
        ⟨⟨true,11861601606⟩,⟨true,11819218179⟩⟩, ⟨⟨false,1205799182⟩,⟨false,1211108061⟩⟩,
        ⟨⟨true,125809182⟩,⟨true,125155491⟩⟩, ⟨⟨false,13161263⟩,⟨false,13241117⟩⟩,
        ⟨⟨true,1408198⟩,⟨true,1398239⟩⟩, ⟨⟨false,149671⟩,⟨false,151183⟩⟩,
        ⟨⟨true,16522⟩,⟨true,16004⟩⟩, ⟨⟨false,1593⟩,⟨false,2005⟩⟩, ⟨⟨true,432⟩,⟨true,39⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13957548274103⟩,⟨false,13971243263053⟩⟩, [
        ⟨⟨false,13898263298672⟩,⟨false,13911979819384⟩⟩,
        ⟨⟨true,1232907603331⟩,⟨true,1230525275450⟩⟩,
        ⟨⟨false,118083824094⟩,⟨false,118411170222⟩⟩,
        ⟨⟨true,11798916552⟩,⟨true,11756671289⟩⟩, ⟨⟨false,1199227966⟩,⟨false,1204516725⟩⟩,
        ⟨⟨true,125108257⟩,⟨true,124457247⟩⟩, ⟨⟨false,13086436⟩,⟨false,13165995⟩⟩,
        ⟨⟨true,1400094⟩,⟨true,1390138⟩⟩, ⟨⟨false,148778⟩,⟨false,150332⟩⟩,
        ⟨⟨true,16444⟩,⟨true,15875⟩⟩, ⟨⟨false,1569⟩,⟨false,2026⟩⟩, ⟨⟨true,449⟩,⟨true,7⟩⟩], [
        ⟨⟨false,13957548274103⟩,⟨false,13971243263053⟩⟩,
        ⟨⟨true,1238813671494⟩,⟨true,1236428238690⟩⟩,
        ⟨⟨false,118685986629⟩,⟨false,119014165468⟩⟩,
        ⟨⟨true,11861552104⟩,⟨true,11819167634⟩⟩, ⟨⟨false,1205799685⟩,⟨false,1211108621⟩⟩,
        ⟨⟨true,125809197⟩,⟨true,125155458⟩⟩, ⟨⟨false,13161247⟩,⟨false,13241149⟩⟩,
        ⟨⟨true,1408215⟩,⟨true,1398208⟩⟩, ⟨⟨false,149655⟩,⟨false,151215⟩⟩,
        ⟨⟨true,16539⟩,⟨true,15973⟩⟩, ⟨⟨false,1577⟩,⟨false,2037⟩⟩, ⟨⟨true,449⟩,⟨true,8⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14020801391960⟩,⟨false,14034516332570⟩⟩, [
        ⟨⟨false,13961502828997⟩,⟨false,13975239369244⟩⟩,
        ⟨⟨true,1231628221514⟩,⟨true,1229241936335⟩⟩,
        ⟨⟨false,118110853247⟩,⟨false,118438348685⟩⟩,
        ⟨⟨true,11798322601⟩,⟨true,11756072456⟩⟩, ⟨⟨false,1199241459⟩,⟨false,1204530401⟩⟩,
        ⟨⟨true,125107963⟩,⟨true,124456903⟩⟩, ⟨⟨false,13086423⟩,⟨false,13166030⟩⟩,
        ⟨⟨true,1400110⟩,⟨true,1390106⟩⟩, ⟨⟨false,148762⟩,⟨false,150364⟩⟩,
        ⟨⟨true,16460⟩,⟨true,15843⟩⟩, ⟨⟨false,1553⟩,⟨false,2058⟩⟩, ⟨⟨true,465⟩,⟨false,25⟩⟩], [
        ⟨⟨false,14020801391960⟩,⟨false,14034516332570⟩⟩,
        ⟨⟨true,1237533991051⟩,⟨true,1235144601732⟩⟩,
        ⟨⟨false,118713022576⟩,⟨false,119041350722⟩⟩,
        ⟨⟨true,11860957994⟩,⟨true,11818568641⟩⟩, ⟨⟨false,1205813183⟩,⟨false,1211122303⟩⟩,
        ⟨⟨true,125808903⟩,⟨true,125155114⟩⟩, ⟨⟨false,13161234⟩,⟨false,13241184⟩⟩,
        ⟨⟨true,1408231⟩,⟨true,1398176⟩⟩, ⟨⟨false,149639⟩,⟨false,151247⟩⟩,
        ⟨⟨true,16555⟩,⟨true,15941⟩⟩, ⟨⟨false,1561⟩,⟨false,2069⟩⟩, ⟨⟨true,465⟩,⟨false,24⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14057836428747⟩,⟨false,14071569078671⟩⟩, [
        ⟨⟨false,13998514602232⟩,⟨false,14012268921024⟩⟩,
        ⟨⟨true,1230327957239⟩,⟨true,1227938920918⟩⟩,
        ⟨⟨false,118157208012⟩,⟨false,118484878869⟩⟩,
        ⟨⟨true,11796646025⟩,⟨true,11754386894⟩⟩, ⟨⟨false,1199302923⟩,⟨false,1204592331⟩⟩,
        ⟨⟨true,125105702⟩,⟨true,124454575⟩⟩, ⟨⟨false,13086484⟩,⟨false,13166142⟩⟩,
        ⟨⟨true,1400126⟩,⟨true,1390074⟩⟩, ⟨⟨false,148746⟩,⟨false,150396⟩⟩,
        ⟨⟨true,16476⟩,⟨true,15811⟩⟩, ⟨⟨false,1537⟩,⟨false,2090⟩⟩, ⟨⟨true,481⟩,⟨false,57⟩⟩], [
        ⟨⟨false,14057836428747⟩,⟨false,14071569078671⟩⟩,
        ⟨⟨true,1236232885441⟩,⟨true,1233840746016⟩⟩,
        ⟨⟨false,118759408197⟩,⟨false,119087911769⟩⟩,
        ⟨⟨true,11859280270⟩,⟨true,11816881932⟩⟩, ⟨⟨false,1205874689⟩,⟨false,1211184278⟩⟩,
        ⟨⟨true,125806640⟩,⟨true,125152784⟩⟩, ⟨⟨false,13161295⟩,⟨false,13241296⟩⟩,
        ⟨⟨true,1408247⟩,⟨true,1398144⟩⟩, ⟨⟨false,149623⟩,⟨false,151279⟩⟩,
        ⟨⟨true,16571⟩,⟨true,15909⟩⟩, ⟨⟨false,1545⟩,⟨false,2101⟩⟩, ⟨⟨true,481⟩,⟨false,56⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14079334560099⟩,⟨false,14093081085746⟩⟩, [
        ⟨⟨false,14019985492475⟩,⟨false,14033753740864⟩⟩,
        ⟨⟨true,1229252031107⟩,⟨true,1226861040066⟩⟩,
        ⟨⟨false,118211516592⟩,⟨false,118539356109⟩⟩,
        ⟨⟨true,11793884629⟩,⟨true,11751613513⟩⟩, ⟨⟨false,1199444326⟩,⟨false,1204734555⟩⟩,
        ⟨⟨true,125098431⟩,⟨true,124447207⟩⟩, ⟨⟨false,13086839⟩,⟨false,13166547⟩⟩,
        ⟨⟨true,1400131⟩,⟨true,1390030⟩⟩, ⟨⟨false,148730⟩,⟨false,150428⟩⟩,
        ⟨⟨true,16492⟩,⟨true,15779⟩⟩, ⟨⟨false,1521⟩,⟨false,2122⟩⟩, ⟨⟨true,497⟩,⟨false,89⟩⟩], [
        ⟨⟨false,14079334560099⟩,⟨false,14093081085746⟩⟩,
        ⟨⟨true,1235155574252⟩,⟨true,1232761481011⟩⟩,
        ⟨⟨false,118813787711⟩,⟨false,119142459981⟩⟩,
        ⟨⟨true,11856515216⟩,⟨true,11814104886⟩⟩, ⟨⟨false,1206016282⟩,⟨false,1211326693⟩⟩,
        ⟨⟨true,125799361⟩,⟨true,125145407⟩⟩, ⟨⟨false,13161651⟩,⟨false,13241701⟩⟩,
        ⟨⟨true,1408252⟩,⟨true,1398100⟩⟩, ⟨⟨false,149607⟩,⟨false,151311⟩⟩,
        ⟨⟨true,16587⟩,⟨true,15877⟩⟩, ⟨⟨false,1529⟩,⟨false,2133⟩⟩, ⟨⟨true,497⟩,⟨false,88⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14091706725895⟩,⟨false,14105463362227⟩⟩, [
        ⟨⟨false,14032331245428⟩,⟨false,14046109639842⟩⟩,
        ⟨⟨true,1228447475205⟩,⟨true,1226055067228⟩⟩,
        ⟨⟨false,118264175927⟩,⟨false,118592162893⟩⟩,
        ⟨⟨true,11790422871⟩,⟨true,11748138472⟩⟩, ⟨⟨false,1199672877⟩,⟨false,1204964245⟩⟩,
        ⟨⟨true,125083298⟩,⟨true,124431936⟩⟩, ⟨⟨false,13087824⟩,⟨false,13167587⟩⟩,
        ⟨⟨true,1400087⟩,⟨true,1389938⟩⟩, ⟨⟨false,148714⟩,⟨false,150460⟩⟩,
        ⟨⟨true,16508⟩,⟨true,15747⟩⟩, ⟨⟨false,1505⟩,⟨false,2154⟩⟩, ⟨⟨true,513⟩,⟨false,121⟩⟩], [
        ⟨⟨false,14091706725895⟩,⟨false,14105463362227⟩⟩,
        ⟨⟨true,1234349281963⟩,⟨true,1231953772362⟩⟩,
        ⟨⟨false,118866561692⟩,⟨false,119195381494⟩⟩,
        ⟨⟨true,11853045855⟩,⟨true,11810622232⟩⟩, ⟨⟨false,1206245340⟩,⟨false,1211556892⟩⟩,
        ⟨⟨true,125784195⟩,⟨true,125130103⟩⟩, ⟨⟨false,13162638⟩,⟨false,13242746⟩⟩,
        ⟨⟨true,1408208⟩,⟨true,1398007⟩⟩, ⟨⟨false,149591⟩,⟨false,151343⟩⟩,
        ⟨⟨true,16603⟩,⟨true,15845⟩⟩, ⟨⟨false,1513⟩,⟨false,2165⟩⟩, ⟨⟨true,513⟩,⟨false,120⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14098765801555⟩,⟨false,14112529451080⟩⟩, [
        ⟨⟨false,14039367490583⟩,⟨false,14053152917876⟩⟩,
        ⟨⟨true,1227882438202⟩,⟨true,1225489007776⟩⟩,
        ⟨⟨false,118309681863⟩,⟨false,118637790309⟩⟩,
        ⟨⟨true,11786747360⟩,⟨true,11744449816⟩⟩, ⟨⟨false,1199970606⟩,⟨false,1205263327⟩⟩,
        ⟨⟨true,125059133⟩,⟨true,124407596⟩⟩, ⟨⟨false,13089771⟩,⟨false,13169593⟩⟩,
        ⟨⟨true,1399950⟩,⟨true,1389752⟩⟩, ⟨⟨false,148702⟩,⟨false,150496⟩⟩,
        ⟨⟨true,16524⟩,⟨true,15715⟩⟩, ⟨⟨false,1489⟩,⟨false,2186⟩⟩, ⟨⟨true,529⟩,⟨false,153⟩⟩], [
        ⟨⟨false,14098765801555⟩,⟨false,14112529451080⟩⟩,
        ⟨⟨true,1233782400878⟩,⟨true,1231385868844⟩⟩,
        ⟨⟨false,118912217013⟩,⟨false,119241158427⟩⟩,
        ⟨⟨true,11849358209⟩,⟨true,11806921418⟩⟩, ⟨⟨false,1206544055⟩,⟨false,1211856965⟩⟩,
        ⟨⟨true,125759947⟩,⟨true,125105678⟩⟩, ⟨⟨false,13164591⟩,⟨false,13244759⟩⟩,
        ⟨⟨true,1408070⟩,⟨true,1397821⟩⟩, ⟨⟨false,149579⟩,⟨false,151379⟩⟩,
        ⟨⟨true,16619⟩,⟨true,15813⟩⟩, ⟨⟨false,1497⟩,⟨false,2197⟩⟩, ⟨⟨true,529⟩,⟨false,152⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14102758872502⟩,⟨false,14116527211122⟩⟩, [
        ⟨⟨false,14043342321675⟩,⟨false,14057132446803⟩⟩,
        ⟨⟨true,1227502778276⟩,⟨true,1225108624196⟩⟩,
        ⟨⟨false,118346020685⟩,⟨false,118674225381⟩⟩,
        ⟨⟨true,11783262071⟩,⟨true,11740952468⟩⟩, ⟨⟨false,1200305570⟩,⟨false,1205599743⟩⟩,
        ⟨⟨true,125026893⟩,⟨true,124375146⟩⟩, ⟨⟨false,13092862⟩,⟨false,13172748⟩⟩,
        ⟨⟨true,1399673⟩,⟨true,1389425⟩⟩, ⟨⟨false,148708⟩,⟨false,150550⟩⟩,
        ⟨⟨true,16540⟩,⟨true,15683⟩⟩, ⟨⟨false,1473⟩,⟨false,2218⟩⟩, ⟨⟨true,545⟩,⟨false,185⟩⟩], [
        ⟨⟨false,14102758872502⟩,⟨false,14116527211122⟩⟩,
        ⟨⟨true,1233400991485⟩,⟨true,1231003735318⟩⟩,
        ⟨⟨false,118948723983⟩,⟨false,119277761826⟩⟩,
        ⟨⟨true,11845856726⟩,⟨true,11803407847⟩⟩, ⟨⟨false,1206880583⟩,⟨false,1212194950⟩⟩,
        ⟨⟨true,125727558⟩,⟨true,125073078⟩⟩, ⟨⟨false,13167696⟩,⟨false,13247930⟩⟩,
        ⟨⟨true,1407791⟩,⟨true,1397492⟩⟩, ⟨⟨false,149585⟩,⟨false,151433⟩⟩,
        ⟨⟨true,16635⟩,⟨true,15781⟩⟩, ⟨⟨false,1481⟩,⟨false,2229⟩⟩, ⟨⟨true,545⟩,⟨false,184⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14104998229323⟩,⟨false,14118769612653⟩⟩, [
        ⟨⟨false,14045567932555⟩,⟨false,14059361104428⟩⟩,
        ⟨⟨true,1227256170427⟩,⟨true,1224861515297⟩⟩,
        ⟨⟨false,118373388492⟩,⟨false,118701667300⟩⟩,
        ⟨⟨true,11780220174⟩,⟨true,11737900146⟩⟩, ⟨⟨false,1200644187⟩,⟨false,1205939799⟩⟩,
        ⟨⟨true,124989160⟩,⟨true,124337181⟩⟩, ⟨⟨false,13097056⟩,⟨false,13177012⟩⟩,
        ⟨⟨true,1399226⟩,⟨true,1388926⟩⟩, ⟨⟨false,148737⟩,⟨false,150627⟩⟩,
        ⟨⟨true,16556⟩,⟨true,15651⟩⟩, ⟨⟨false,1457⟩,⟨false,2250⟩⟩, ⟨⟨true,561⟩,⟨false,217⟩⟩], [
        ⟨⟨false,14104998229323⟩,⟨false,14118769612653⟩⟩,
        ⟨⟨true,1233152855753⟩,⟨true,1230755097716⟩⟩,
        ⟨⟨false,118976261882⟩,⟨false,119305374047⟩⟩,
        ⟨⟨true,11842795865⟩,⟨true,11800336522⟩⟩, ⟨⟨false,1207221319⟩,⟨false,1212537129⟩⟩,
        ⟨⟨true,125689589⟩,⟨true,125034877⟩⟩, ⟨⟨false,13171914⟩,⟨false,13252222⟩⟩,
        ⟨⟨true,1407340⟩,⟨true,1396990⟩⟩, ⟨⟨false,149614⟩,⟨false,151510⟩⟩,
        ⟨⟨true,16651⟩,⟨true,15749⟩⟩, ⟨⟨false,1465⟩,⟨false,2261⟩⟩, ⟨⟨true,561⟩,⟨false,216⟩⟩,
        ⟨⟨true,249⟩,⟨false,525⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,137438953472⟩,⟨false,147256021577⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,137438953472⟩,⟨false,147256021577⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z63B0
