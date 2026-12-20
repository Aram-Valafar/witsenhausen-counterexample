import Discharge.CalEarly.P3Z95D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z95B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z95D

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

private def midA : Iv := ⟨⟨false,22723624852641⟩,⟨false,22725664267204⟩⟩
private def halfA : Iv := ⟨⟨false,4016296970335⟩,⟨false,4016360355315⟩⟩
private def midB : Iv := ⟨⟨false,30755988525697⟩,⟨false,30757039925468⟩⟩
private def halfB : Iv := ⟨⟨false,4015015302948⟩,⟨false,4016066702719⟩⟩
private def midDiff : Iv := ⟨⟨true,8032363673057⟩,⟨true,8031375658261⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141707346739⟩,⟨true,4141649420574⟩⟩,
    ⟨⟨false,132065593841⟩,⟨false,132066522865⟩⟩, ⟨⟨false,1181473997⟩,⟨false,1181564921⟩⟩,
    ⟨⟨true,13611634⟩,⟨true,13611499⟩⟩, ⟨⟨true,1049484⟩,⟨true,1049392⟩⟩,
    ⟨⟨false,10879⟩,⟨false,10884⟩⟩, ⟨⟨false,1366⟩,⟨false,1371⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141651994870⟩,⟨false,4141704808197⟩⟩,
    ⟨⟨false,127394208005⟩,⟨false,127430237070⟩⟩, ⟨⟨false,1374220357⟩,⟨false,1374893578⟩⟩,
    ⟨⟨true,10950164⟩,⟨true,10937272⟩⟩, ⟨⟨true,1158714⟩,⟨true,1157419⟩⟩,
    ⟨⟨false,3829⟩,⟨false,3853⟩⟩, ⟨⟨false,1661⟩,⟨false,1670⟩⟩, ⟨⟨false,16⟩,⟨false,22⟩⟩,
    ⟨⟨true,5⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1850758862917⟩,⟨false,1851369234770⟩⟩, [
        ⟨⟨false,1839128059834⟩,⟨false,1839744922196⟩⟩,
        ⟨⟨true,206441191405⟩,⟨true,206267921469⟩⟩,
        ⟨⟨false,23165834202⟩,⟨false,23197218203⟩⟩, ⟨⟨true,2610185423⟩,⟨true,2605288235⟩⟩,
        ⟨⟨false,293392709⟩,⟨false,294101277⟩⟩, ⟨⟨true,33182263⟩,⟨true,33084280⟩⟩,
        ⟨⟨false,3735633⟩,⟨false,3748800⟩⟩, ⟨⟨true,424093⟩,⟨true,422334⟩⟩,
        ⟨⟨false,47795⟩,⟨false,48053⟩⟩, ⟨⟨true,5469⟩,⟨true,5395⟩⟩,
        ⟨⟨false,588⟩,⟨false,644⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1850758862917⟩,⟨false,1851369234770⟩⟩,
        ⟨⟨true,207749188426⟩,⟨true,207575961273⟩⟩,
        ⟨⟨false,23313139363⟩,⟨false,23344597409⟩⟩, ⟨⟨true,2626813766⟩,⟨true,2621899164⟩⟩,
        ⟨⟨false,295268317⟩,⟨false,295979890⟩⟩, ⟨⟨true,33394785⟩,⟨true,33296334⟩⟩,
        ⟨⟨false,3759637⟩,⟨false,3772874⟩⟩, ⟨⟨true,426820⟩,⟨true,425054⟩⟩,
        ⟨⟨false,48105⟩,⟨false,48361⟩⟩, ⟨⟨true,5506⟩,⟨true,5431⟩⟩,
        ⟨⟨false,595⟩,⟨false,650⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3196209760623⟩,⟨false,3197212638845⟩⟩, [
        ⟨⟨false,3178162990509⟩,⟨false,3179176989562⟩⟩,
        ⟨⟨true,337288431506⟩,⟨true,337000667957⟩⟩,
        ⟨⟨false,35952912456⟩,⟨false,36003070271⟩⟩, ⟨⟨true,3865764916⟩,⟨true,3858269115⟩⟩,
        ⟨⟨false,416389517⟩,⟨false,417429362⟩⟩, ⟨⟨true,45317574⟩,⟨true,45179331⟩⟩,
        ⟨⟨false,4927065⟩,⟨false,4944998⟩⟩, ⟨⟨true,542222⟩,⟨true,539884⟩⟩,
        ⟨⟨false,59393⟩,⟨false,59756⟩⟩, ⟨⟨true,6652⟩,⟨true,6520⟩⟩,
        ⟨⟨false,677⟩,⟨false,783⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3196209760623⟩,⟨false,3197212638845⟩⟩,
        ⟨⟨true,339225049055⟩,⟨true,338937400575⟩⟩,
        ⟨⟨false,36161932690⟩,⟨false,36212195704⟩⟩, ⟨⟨true,3888469049⟩,⟨true,3880948927⟩⟩,
        ⟨⟨false,418862955⟩,⟨false,419906875⟩⟩, ⟨⟨true,45589233⟩,⟨true,45450375⟩⟩,
        ⟨⟨false,4956898⟩,⟨false,4974918⟩⟩, ⟨⟨true,545528⟩,⟨true,543181⟩⟩,
        ⟨⟨false,59763⟩,⟨false,60119⟩⟩, ⟨⟨true,6692⟩,⟨true,6564⟩⟩,
        ⟨⟨false,684⟩,⟨false,790⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4166198208518⟩,⟨false,4167447181279⟩⟩, [
        ⟨⟨false,4144800094826⟩,⟨false,4146063302740⟩⟩,
        ⟨⟨true,417632071335⟩,⟨true,417268980576⟩⟩,
        ⟨⟨false,42635319346⟩,⟨false,42696416013⟩⟩, ⟨⟨true,4424795653⟩,⟨true,4415987209⟩⟩,
        ⟨⟨false,463052381⟩,⟨false,464236372⟩⟩, ⟨⟨true,49246279⟩,⟨true,49092973⟩⟩,
        ⟨⟨false,5256070⟩,⟨false,5275554⟩⟩, ⟨⟨true,570112⟩,⟨true,567594⟩⟩,
        ⟨⟨false,61710⟩,⟨false,62136⟩⟩, ⟨⟨true,6878⟩,⟨true,6695⟩⟩,
        ⟨⟨false,670⟩,⟨false,824⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4166198208518⟩,⟨false,4167447181279⟩⟩,
        ⟨⟨true,419848337227⟩,⟨true,419485420410⟩⟩,
        ⟨⟨false,42867742143⟩,⟨false,42928956317⟩⟩, ⟨⟨true,4449465106⟩,⟨true,4440629822⟩⟩,
        ⟨⟨false,465690833⟩,⟨false,466879239⟩⟩, ⟨⟨true,49531884⟩,⟨true,49377919⟩⟩,
        ⟨⟨false,5287077⟩,⟨false,5306651⟩⟩, ⟨⟨true,573519⟩,⟨true,570989⟩⟩,
        ⟨⟨false,62089⟩,⟨false,62509⟩⟩, ⟨⟨true,6918⟩,⟨true,6739⟩⟩,
        ⟨⟨false,677⟩,⟨false,831⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4859697409427⟩,⟨false,4861095994937⟩⟩, [
        ⟨⟨false,4836671358352⟩,⟨false,4838086147500⟩⟩,
        ⟨⟨true,464988625188⟩,⟨true,464576057006⟩⟩,
        ⟨⟨false,45882267613⟩,⟨false,45949527526⟩⟩, ⟨⟨true,4649104387⟩,⟨true,4639674920⟩⟩,
        ⟨⟨false,478518759⟩,⟨false,479759708⟩⟩, ⟨⟨true,50324424⟩,⟨true,50166141⟩⟩,
        ⟨⟨false,5330775⟩,⟨false,5350709⟩⟩, ⟨⟨true,575386⟩,⟨true,572792⟩⟩,
        ⟨⟨false,62053⟩,⟨false,62530⟩⟩, ⟨⟨true,6927⟩,⟨true,6696⟩⟩,
        ⟨⟨false,654⟩,⟨false,856⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4859697409427⟩,⟨false,4861095994937⟩⟩,
        ⟨⟨true,467317006386⟩,⟨true,466904648718⟩⟩,
        ⟨⟨false,46122444950⟩,⟨false,46189826878⟩⟩, ⟨⟨true,4674312731⟩,⟨true,4664855606⟩⟩,
        ⟨⟨false,481194678⟩,⟨false,482440128⟩⟩, ⟨⟨true,50612656⟩,⟨true,50453704⟩⟩,
        ⟨⟨false,5361963⟩,⟨false,5381989⟩⟩, ⟨⟨true,578809⟩,⟨true,576201⟩⟩,
        ⟨⟨false,62433⟩,⟨false,62903⟩⟩, ⟨⟨true,6967⟩,⟨true,6740⟩⟩,
        ⟨⟨false,661⟩,⟨false,863⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5351404035593⟩,⟨false,5352890051733⟩⟩, [
        ⟨⟨false,5327665215193⟩,⟨false,5329168587754⟩⟩,
        ⟨⟨true,491359477210⟩,⟨true,490914393936⟩⟩,
        ⟨⟨false,47303941957⟩,⟨false,47374510873⟩⟩, ⟨⟨true,4726574719⟩,⟨true,4716878116⟩⟩,
        ⟨⟨false,482735732⟩,⟨false,483996244⟩⟩, ⟨⟨true,50557428⟩,⟨true,50397754⟩⟩,
        ⟨⟨false,5343549⟩,⟨false,5363607⟩⟩, ⟨⟨true,576124⟩,⟨true,573477⟩⟩,
        ⟨⟨false,62068⟩,⟨false,62594⟩⟩, ⟨⟨true,6959⟩,⟨true,6680⟩⟩,
        ⟨⟨false,638⟩,⟨false,888⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5351404035593⟩,⟨false,5352890051733⟩⟩,
        ⟨⟨true,493726546659⟩,⟨true,493281692180⟩⟩,
        ⟨⟨false,47546233523⟩,⟨false,47616925950⟩⟩, ⟨⟨true,4751899416⟩,⟨true,4742174935⟩⟩,
        ⟨⟨false,485418065⟩,⟨false,486683099⟩⟩, ⟨⟨true,50846018⟩,⟨true,50685671⟩⟩,
        ⟨⟨false,5374756⟩,⟨false,5394908⟩⟩, ⟨⟨true,579549⟩,⟨true,576887⟩⟩,
        ⟨⟨false,62448⟩,⟨false,62967⟩⟩, ⟨⟨true,6999⟩,⟨true,6724⟩⟩,
        ⟨⟨false,645⟩,⟨false,895⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5697141823454⟩,⟨false,5698676219396⟩⟩, [
        ⟨⟨false,5673138458822⟩,⟨false,5674690817045⟩⟩,
        ⟨⟨true,504799511727⟩,⟨true,504332988124⟩⟩,
        ⟨⟨false,47831390753⟩,⟨false,47903604703⟩⟩, ⟨⟨true,4747642606⟩,⟨true,4737847310⟩⟩,
        ⟨⟨false,483578301⟩,⟨false,484844203⟩⟩, ⟨⟨true,50591913⟩,⟨true,50431936⟩⟩,
        ⟨⟨false,5344925⟩,⟨false,5365043⟩⟩, ⟨⟨true,576208⟩,⟨true,573512⟩⟩,
        ⟨⟨false,62052⟩,⟨false,62626⟩⟩, ⟨⟨true,6991⟩,⟨true,6664⟩⟩,
        ⟨⟨false,622⟩,⟨false,920⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5697141823454⟩,⟨false,5698676219396⟩⟩,
        ⟨⟨true,507177091219⟩,⟨true,506710803411⟩⟩,
        ⟨⟨false,48074104909⟩,⟨false,48146442800⟩⟩, ⟨⟨true,4772984499⟩,⟨true,4763161277⟩⟩,
        ⟨⟨false,486261333⟩,⟨false,487531764⟩⟩, ⟨⟨true,50880532⟩,⟨true,50719879⟩⟩,
        ⟨⟨false,5376135⟩,⟨false,5396346⟩⟩, ⟨⟨true,579633⟩,⟨true,576922⟩⟩,
        ⟨⟨false,62432⟩,⟨false,62999⟩⟩, ⟨⟨true,7031⟩,⟨true,6708⟩⟩,
        ⟨⟨false,629⟩,⟨false,927⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5938225790106⟩,⟨false,5939784800916⟩⟩, [
        ⟨⟨false,5914150662011⟩,⟨false,5915727897164⟩⟩,
        ⟨⟨true,510591009932⟩,⟨true,510110258997⟩⟩,
        ⟨⟨false,47974279233⟩,⟨false,48047198416⟩⟩, ⟨⟨true,4751303713⟩,⟨true,4741481050⟩⟩,
        ⟨⟨false,483672945⟩,⟨false,484939851⟩⟩, ⟨⟨true,50594482⟩,⟨true,50434432⟩⟩,
        ⟨⟨false,5344968⟩,⟨false,5365135⟩⟩, ⟨⟨true,576240⟩,⟨true,573496⟩⟩,
        ⟨⟨false,62036⟩,⟨false,62658⟩⟩, ⟨⟨true,7023⟩,⟨true,6648⟩⟩,
        ⟨⟨false,606⟩,⟨false,952⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5938225790106⟩,⟨false,5939784800916⟩⟩,
        ⟨⟨true,512970412623⟩,⟨true,512489899118⟩⟩,
        ⟨⟨false,48217040923⟩,⟨false,48290084141⟩⟩, ⟨⟨true,4776646877⟩,⟨true,4766796282⟩⟩,
        ⟨⟨false,486356013⟩,⟨false,487627445⟩⟩, ⟨⟨true,50883101⟩,⟨true,50722375⟩⟩,
        ⟨⟨false,5376178⟩,⟨false,5396438⟩⟩, ⟨⟨true,579665⟩,⟨true,576906⟩⟩,
        ⟨⟨false,62416⟩,⟨false,63031⟩⟩, ⟨⟨true,7063⟩,⟨true,6692⟩⟩,
        ⟨⟨false,613⟩,⟨false,959⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6104939186284⟩,⟨false,6106508919539⟩⟩, [
        ⟨⟨false,6080855641245⟩,⟨false,6082443661139⟩⟩,
        ⟨⟨true,512106281338⟩,⟨true,511616004687⟩⟩,
        ⟨⟨false,47990951561⟩,⟨false,48064067976⟩⟩, ⟨⟨true,4751511632⟩,⟨true,4741685355⟩⟩,
        ⟨⟨false,483675580⟩,⟨false,484942584⟩⟩, ⟨⟨true,50594546⟩,⟨true,50434447⟩⟩,
        ⟨⟨false,5344952⟩,⟨false,5365167⟩⟩, ⟨⟨true,576272⟩,⟨true,573480⟩⟩,
        ⟨⟨false,62020⟩,⟨false,62690⟩⟩, ⟨⟨true,7055⟩,⟨true,6632⟩⟩,
        ⟨⟨false,590⟩,⟨false,984⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6104939186284⟩,⟨false,6106508919539⟩⟩,
        ⟨⟨true,514485787075⟩,⟨true,513995747880⟩⟩,
        ⟨⟨false,48233714583⟩,⟨false,48306955054⟩⟩, ⟨⟨true,4776854814⟩,⟨true,4767000605⟩⟩,
        ⟨⟨false,486358648⟩,⟨false,487630178⟩⟩, ⟨⟨true,50883165⟩,⟨true,50722390⟩⟩,
        ⟨⟨false,5376162⟩,⟨false,5396470⟩⟩, ⟨⟨true,579697⟩,⟨true,576890⟩⟩,
        ⟨⟨false,62400⟩,⟨false,63063⟩⟩, ⟨⟨true,7095⟩,⟨true,6676⟩⟩,
        ⟨⟨false,597⟩,⟨false,991⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6219265248612⟩,⟨false,6220842292370⟩⟩, [
        ⟨⟨false,6195178600576⟩,⟨false,6196773961815⟩⟩,
        ⟨⟨true,511429794352⟩,⟨true,510933058083⟩⟩,
        ⟨⟨false,47997083578⟩,⟨false,48070285963⟩⟩, ⟨⟨true,4751448953⟩,⟨true,4741621382⟩⟩,
        ⟨⟨false,483676249⟩,⟨false,484943315⟩⟩, ⟨⟨true,50594559⟩,⟨true,50434412⟩⟩,
        ⟨⟨false,5344936⟩,⟨false,5365199⟩⟩, ⟨⟨true,576289⟩,⟨true,573449⟩⟩,
        ⟨⟨false,62004⟩,⟨false,62722⟩⟩, ⟨⟨true,7072⟩,⟨true,6601⟩⟩,
        ⟨⟨false,574⟩,⟨false,1016⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6219265248612⟩,⟨false,6220842292370⟩⟩,
        ⟨⟨true,513809268283⟩,⟨true,513312769759⟩⟩,
        ⟨⟨false,48239846948⟩,⟨false,48313173390⟩⟩, ⟨⟨true,4776792133⟩,⟨true,4766936629⟩⟩,
        ⟨⟨false,486359317⟩,⟨false,487630909⟩⟩, ⟨⟨true,50883178⟩,⟨true,50722355⟩⟩,
        ⟨⟨false,5376146⟩,⟨false,5396502⟩⟩, ⟨⟨true,579714⟩,⟨true,576859⟩⟩,
        ⟨⟨false,62384⟩,⟨false,63095⟩⟩, ⟨⟨true,7112⟩,⟨true,6645⟩⟩,
        ⟨⟨false,581⟩,⟨false,1023⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6297013646430⟩,⟨false,6298598942523⟩⟩, [
        ⟨⟨false,6272909051010⟩,⟨false,6274512749944⟩⟩,
        ⟨⟨true,509798151523⟩,⟨true,509296973100⟩⟩,
        ⟨⟨false,48032799312⟩,⟨false,48106179467⟩⟩, ⟨⟨true,4750637100⟩,⟨true,4740803349⟩⟩,
        ⟨⟨false,483695311⟩,⟨false,484962600⟩⟩, ⟨⟨true,50594121⟩,⟨true,50433922⟩⟩,
        ⟨⟨false,5344926⟩,⟨false,5365237⟩⟩, ⟨⟨true,576305⟩,⟨true,573417⟩⟩,
        ⟨⟨false,61988⟩,⟨false,62754⟩⟩, ⟨⟨true,7088⟩,⟨true,6569⟩⟩,
        ⟨⟨false,558⟩,⟨false,1048⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6297013646430⟩,⟨false,6298598942523⟩⟩,
        ⟨⟨true,512177217369⟩,⟨true,511676277807⟩⟩,
        ⟨⟨false,48275572266⟩,⟨false,48349076483⟩⟩, ⟨⟨true,4775980050⟩,⟨true,4766118363⟩⟩,
        ⟨⟨false,486378384⟩,⟨false,487650201⟩⟩, ⟨⟨true,50882740⟩,⟨true,50721865⟩⟩,
        ⟨⟨false,5376136⟩,⟨false,5396540⟩⟩, ⟨⟨true,579730⟩,⟨true,576827⟩⟩,
        ⟨⟨false,62368⟩,⟨false,63127⟩⟩, ⟨⟨true,7128⟩,⟨true,6613⟩⟩,
        ⟨⟨false,565⟩,⟨false,1055⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6349448285364⟩,⟨false,6351041375890⟩⟩, [
        ⟨⟨false,6325308874537⟩,⟨false,6326920466945⟩⟩,
        ⟨⟨true,507904882332⟩,⟨true,507400613959⟩⟩,
        ⟨⟨false,48102200519⟩,⟨false,48175793063⟩⟩, ⟨⟨true,4748057099⟩,⟨true,4738211765⟩⟩,
        ⟨⟨false,483792500⟩,⟨false,485060411⟩⟩, ⟨⟨true,50590434⟩,⟨true,50430162⟩⟩,
        ⟨⟨false,5345046⟩,⟨false,5365406⟩⟩, ⟨⟨true,576321⟩,⟨true,573385⟩⟩,
        ⟨⟨false,61972⟩,⟨false,62786⟩⟩, ⟨⟨true,7104⟩,⟨true,6537⟩⟩,
        ⟨⟨false,542⟩,⟨false,1080⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6349448285364⟩,⟨false,6351041375890⟩⟩,
        ⟨⟨true,510282653911⟩,⟨true,509778626215⟩⟩,
        ⟨⟨false,48345022243⟩,⟨false,48418738842⟩⟩, ⟨⟨true,4773398190⟩,⟨true,4763524916⟩⟩,
        ⟨⟨false,486475641⟩,⟨false,487748084⟩⟩, ⟨⟨true,50879052⟩,⟨true,50718102⟩⟩,
        ⟨⟨false,5376256⟩,⟨false,5396709⟩⟩, ⟨⟨true,579746⟩,⟨true,576795⟩⟩,
        ⟨⟨false,62352⟩,⟨false,63159⟩⟩, ⟨⟨true,7144⟩,⟨true,6581⟩⟩,
        ⟨⟨false,549⟩,⟨false,1087⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6384517476210⟩,⟨false,6386117281481⟩⟩, [
        ⟨⟨false,6360331450289⟩,⟨false,6361949848838⟩⟩,
        ⟨⟨true,506106921610⟩,⟨true,505600482448⟩⟩,
        ⟨⟨false,48195170905⟩,⟨false,48268972974⟩⟩, ⟨⟨true,4743215023⟩,⟨true,4733353992⟩⟩,
        ⟨⟨false,484046443⟩,⟨false,485315470⟩⟩, ⟨⟨true,50577045⟩,⟨true,50416655⟩⟩,
        ⟨⟨false,5345734⟩,⟨false,5366149⟩⟩, ⟨⟨true,576306⟩,⟨true,573322⟩⟩,
        ⟨⟨false,61956⟩,⟨false,62818⟩⟩, ⟨⟨true,7120⟩,⟨true,6505⟩⟩,
        ⟨⟨false,526⟩,⟨false,1112⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6384517476210⟩,⟨false,6386117281481⟩⟩,
        ⟨⟨true,508482265489⟩,⟨true,507976069123⟩⟩,
        ⟨⟨false,48438119969⟩,⟨false,48512046094⟩⟩, ⟨⟨true,4768549389⟩,⟨true,4758660407⟩⟩,
        ⟨⟨false,486729943⟩,⟨false,488003501⟩⟩, ⟨⟨true,50865644⟩,⟨true,50704577⟩⟩,
        ⟨⟨false,5376946⟩,⟨false,5397452⟩⟩, ⟨⟨true,579731⟩,⟨true,576732⟩⟩,
        ⟨⟨false,62336⟩,⟨false,63191⟩⟩, ⟨⟨true,7160⟩,⟨true,6549⟩⟩,
        ⟨⟨false,533⟩,⟨false,1119⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6407777697303⟩,⟨false,6409382959521⟩⟩, [
        ⟨⟨false,6383539822388⟩,⟨false,6385163752738⟩⟩,
        ⟨⟨true,504561052151⟩,⟨true,504053076409⟩⟩,
        ⟨⟨false,48298582594⟩,⟨false,48372572602⟩⟩, ⟨⟨true,4736267165⟩,⟨true,4726388022⟩⟩,
        ⟨⟨false,484515239⟩,⟨false,485785880⟩⟩, ⟨⟨true,50545302⟩,⟨true,50384734⟩⟩,
        ⟨⟨false,5347872⟩,⟨false,5368346⟩⟩, ⟨⟨true,576183⟩,⟨true,573151⟩⟩,
        ⟨⟨false,61942⟩,⟨false,62852⟩⟩, ⟨⟨true,7136⟩,⟨true,6473⟩⟩,
        ⟨⟨false,510⟩,⟨false,1144⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6407777697303⟩,⟨false,6409382959521⟩⟩,
        ⟨⟨true,506932912577⟩,⟨true,506425181668⟩⟩,
        ⟨⟨false,48541766711⟩,⟨false,48615880812⟩⟩, ⟨⟨true,4761585604⟩,⟨true,4751678497⟩⟩,
        ⟨⟨false,487199821⟩,⟨false,488474998⟩⟩, ⟨⟨true,50833826⟩,⟨true,50672581⟩⟩,
        ⟨⟨false,5379089⟩,⟨false,5399651⟩⟩, ⟨⟨true,579608⟩,⟨true,576560⟩⟩,
        ⟨⟨false,62322⟩,⟨false,63225⟩⟩, ⟨⟨true,7176⟩,⟨true,6517⟩⟩,
        ⟨⟨false,517⟩,⟨false,1151⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6423077384790⟩,⟨false,6424686901072⟩⟩, [
        ⟨⟨false,6398788014091⟩,⟨false,6400416255000⟩⟩,
        ⟨⟨true,503311564549⟩,⟨true,502802485204⟩⟩,
        ⟨⟨false,48401262635⟩,⟨false,48475412097⟩⟩, ⟨⟨true,4727804681⟩,⟨true,4717906847⟩⟩,
        ⟨⟨false,485214689⟩,⟨false,486487344⟩⟩, ⟨⟨true,50487345⟩,⟨true,50326532⟩⟩,
        ⟨⟨false,5352667⟩,⟨false,5373207⟩⟩, ⟨⟨true,575806⟩,⟨true,572724⟩⟩,
        ⟨⟨false,61952⟩,⟨false,62910⟩⟩, ⟨⟨true,7152⟩,⟨true,6441⟩⟩,
        ⟨⟨false,494⟩,⟨false,1176⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6423077384790⟩,⟨false,6424686901072⟩⟩,
        ⟨⟨true,505679180850⟩,⟨true,505170348228⟩⟩,
        ⟨⟨false,48644797542⟩,⟨false,48719071181⟩⟩, ⟨⟨true,4753094044⟩,⟨true,4743168220⟩⟩,
        ⟨⟨false,487901687⟩,⟨false,489178881⟩⟩, ⟨⟨true,50775667⟩,⟨true,50614176⟩⟩,
        ⟨⟨false,5383902⟩,⟨false,5404530⟩⟩, ⟨⟨true,579230⟩,⟨true,576131⟩⟩,
        ⟨⟨false,62332⟩,⟨false,63283⟩⟩, ⟨⟨true,7192⟩,⟨true,6485⟩⟩,
        ⟨⟨false,501⟩,⟨false,1183⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6433057416213⟩,⟨false,6434670144136⟩⟩, [
        ⟨⟨false,6408720725664⟩,⟨false,6410352218131⟩⟩,
        ⟨⟨true,502344701573⟩,⟨true,501834816734⟩⟩,
        ⟨⟨false,48495570875⟩,⟨false,48569850745⟩⟩, ⟨⟨true,4718586839⟩,⟨true,4708671070⟩⟩,
        ⟨⟨false,486117518⟩,⟨false,487392437⟩⟩, ⟨⟨true,50398757⟩,⟨true,50237630⟩⟩,
        ⟨⟨false,5361357⟩,⟨false,5381976⟩⟩, ⟨⟨true,574973⟩,⟨true,571839⟩⟩,
        ⟨⟨false,62013⟩,⟨false,63019⟩⟩, ⟨⟨true,7168⟩,⟨true,6409⟩⟩,
        ⟨⟨false,478⟩,⟨false,1208⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6433057416213⟩,⟨false,6434670144136⟩⟩,
        ⟨⟨true,504707692650⟩,⟨true,504198055953⟩⟩,
        ⟨⟨false,48739558792⟩,⟨false,48813962964⟩⟩, ⟨⟨true,4743831740⟩,⟨true,4733887947⟩⟩,
        ⟨⟨false,488808889⟩,⟨false,490088350⟩⟩, ⟨⟨true,50686650⟩,⟨true,50524845⟩⟩,
        ⟨⟨false,5392635⟩,⟨false,5413341⟩⟩, ⟨⟨true,578392⟩,⟨true,575238⟩⟩,
        ⟨⟨false,62393⟩,⟨false,63392⟩⟩, ⟨⟨true,7208⟩,⟨true,6453⟩⟩,
        ⟨⟨false,485⟩,⟨false,1215⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6439513391871⟩,⟨false,6441128481886⟩⟩, [
        ⟨⟨false,6415135655186⟩,⟨false,6416769536251⟩⟩,
        ⟨⟨true,501621085498⟩,⟨true,501110615126⟩⟩,
        ⟨⟨false,48577321850⟩,⟨false,48651705470⟩⟩, ⟨⟨true,4709336771⟩,⟨true,4699404704⟩⟩,
        ⟨⟨false,487165773⟩,⟨false,488443076⟩⟩, ⟨⟨true,50279799⟩,⟨true,50118304⟩⟩,
        ⟨⟨false,5374859⟩,⟨false,5395569⟩⟩, ⟨⟨true,573455⟩,⟨true,570270⟩⟩,
        ⟨⟨false,62163⟩,⟨false,63221⟩⟩, ⟨⟨true,7172⟩,⟨true,6365⟩⟩,
        ⟨⟨false,462⟩,⟨false,1240⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6439513391871⟩,⟨false,6441128481886⟩⟩,
        ⟨⟨true,503979432114⟩,⟨true,503469210743⟩⟩,
        ⟨⟨false,48821836101⟩,⟨false,48896344197⟩⟩, ⟨⟨true,4734521928⟩,⟨true,4724561792⟩⟩,
        ⟨⟨false,489863933⟩,⟨false,491145790⟩⟩, ⟨⟨true,50566916⟩,⟨true,50404745⟩⟩,
        ⟨⟨false,5406225⟩,⟨false,5427022⟩⟩, ⟨⟨true,576867⟩,⟨true,573656⟩⟩,
        ⟨⟨false,62547⟩,⟨false,63594⟩⟩, ⟨⟨true,7212⟩,⟨true,6409⟩⟩,
        ⟨⟨false,469⟩,⟨false,1247⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5049811337400⟩,⟨false,5055891994829⟩⟩, [
        ⟨⟨false,5020292588090⟩,⟨false,5026378375808⟩⟩,
        ⟨⟨true,543924218490⟩,⟨true,542845575207⟩⟩,
        ⟨⟨false,58777258842⟩,⟨false,58940213395⟩⟩, ⟨⟨true,6395423990⟩,⟨true,6372682815⟩⟩,
        ⟨⟨false,691844620⟩,⟨false,694871821⟩⟩, ⟨⟨true,75598025⟩,⟨true,75207402⟩⟩,
        ⟨⟨false,8185956⟩,⟨false,8235296⟩⟩, ⟨⟨true,898274⟩,⟨true,892112⟩⟩,
        ⟨⟨false,97328⟩,⟨false,98117⟩⟩, ⟨⟨true,10750⟩,⟨true,10614⟩⟩,
        ⟨⟨false,1138⟩,⟨false,1199⟩⟩, ⟨⟨true,152⟩,⟨true,102⟩⟩], [
        ⟨⟨false,5049811337400⟩,⟨false,5055891994829⟩⟩,
        ⟨⟨true,547126677911⟩,⟨true,546046048349⟩⟩,
        ⟨⟨false,59124717978⟩,⟨false,59288167873⟩⟩, ⟨⟨true,6433279700⟩,⟨true,6410453872⟩⟩,
        ⟨⟨false,695955848⟩,⟨false,698995669⟩⟩, ⟨⟨true,76047829⟩,⟨true,75655460⟩⟩,
        ⟨⟨false,8234850⟩,⟨false,8284415⟩⟩, ⟨⟨true,903643⟩,⟨true,897454⟩⟩,
        ⟨⟨false,97912⟩,⟨false,98707⟩⟩, ⟨⟨true,10815⟩,⟨true,10675⟩⟩,
        ⟨⟨false,1145⟩,⟨false,1207⟩⟩, ⟨⟨true,155⟩,⟨true,103⟩⟩, ⟨⟨true,12⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8263083597085⟩,⟨false,8272555397125⟩⟩, [
        ⟨⟨false,8219287149778⟩,⟨false,8228770220604⟩⟩,
        ⟨⟨true,845887801652⟩,⟨true,844234771465⟩⟩,
        ⟨⟨false,87223306215⟩,⟨false,87464868321⟩⟩, ⟨⟨true,9094794202⟩,⟨true,9062276527⟩⟩,
        ⟨⟨false,946592671⟩,⟨false,950771510⟩⟩, ⟨⟨true,99899363⟩,⟨true,99377690⟩⟩,
        ⟨⟨false,10483077⟩,⟨false,10547000⟩⟩, ⟨⟨true,1118560⟩,⟨true,1110776⟩⟩,
        ⟨⟨false,118164⟩,⟨false,119156⟩⟩, ⟨⟨true,12783⟩,⟨true,12579⟩⟩,
        ⟨⟨false,1301⟩,⟨false,1417⟩⟩, ⟨⟨true,196⟩,⟨true,95⟩⟩], [
        ⟨⟨false,8263083597085⟩,⟨false,8272555397125⟩⟩,
        ⟨⟨true,850440831137⟩,⟨true,848785220750⟩⟩,
        ⟨⟨false,87698630888⟩,⟨false,87940857582⟩⟩, ⟨⟨true,9144808737⟩,⟨true,9112179460⟩⟩,
        ⟨⟨false,951856923⟩,⟨false,956051984⟩⟩, ⟨⟨true,100459380⟩,⟨true,99935512⟩⟩,
        ⟨⟨false,10542439⟩,⟨false,10606638⟩⟩, ⟨⟨true,1124935⟩,⟨true,1117116⟩⟩,
        ⟨⟨false,118842⟩,⟨false,119842⟩⟩, ⟨⟨true,12857⟩,⟨true,12652⟩⟩,
        ⟨⟨false,1310⟩,⟨false,1427⟩⟩, ⟨⟨true,199⟩,⟨true,96⟩⟩, ⟨⟨true,28⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10290775638220⟩,⟨false,10302085828923⟩⟩, [
        ⟨⟨false,10240437908628⟩,⟨false,10251764124481⟩⟩,
        ⟨⟨true,1008318289697⟩,⟨true,1006365118802⟩⟩,
        ⟨⟨false,100261504468⟩,⟨false,100539691337⟩⟩,
        ⟨⟨true,10149866779⟩,⟨true,10113370088⟩⟩, ⟨⟨false,1031533350⟩,⟨false,1036118325⟩⟩,
        ⟨⟨true,106819735⟩,⟨true,106258150⟩⟩, ⟨⟨false,11041688⟩,⟨false,11109465⟩⟩,
        ⟨⟨true,1164394⟩,⟨true,1156215⟩⟩, ⟨⟨false,121846⟩,⟨false,122920⟩⟩,
        ⟨⟨true,13112⟩,⟨true,12858⟩⟩, ⟨⟨false,1301⟩,⟨false,1466⟩⟩, ⟨⟨true,228⟩,⟨true,79⟩⟩], [
        ⟨⟨false,10290775638220⟩,⟨false,10302085828923⟩⟩,
        ⟨⟨true,1013398789078⟩,⟨true,1011442906664⟩⟩,
        ⟨⟨false,100779444575⟩,⟨false,101058349008⟩⟩,
        ⟨⟨true,10203341110⟩,⟨true,10166725040⟩⟩, ⟨⟨false,1037077876⟩,⟨false,1041679998⟩⟩,
        ⟨⟨true,107402655⟩,⟨true,106838780⟩⟩, ⟨⟨false,11102912⟩,⟨false,11170973⟩⟩,
        ⟨⟨true,1170921⟩,⟨true,1162710⟩⟩, ⟨⟨false,122539⟩,⟨false,123619⟩⟩,
        ⟨⟨true,13188⟩,⟨true,12932⟩⟩, ⟨⟨false,1310⟩,⟨false,1476⟩⟩, ⟨⟨true,231⟩,⟨true,80⟩⟩,
        ⟨⟨true,44⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11559708274597⟩,⟨false,11571980311905⟩⟩, [
        ⟨⟨false,11506582135085⟩,⟨false,11518873251386⟩⟩,
        ⟨⟨true,1092215067428⟩,⟨true,1090107535545⟩⟩,
        ⟨⟨false,105820859413⟩,⟨false,106115450441⟩⟩,
        ⟨⟨true,10521792166⟩,⟨true,10483782412⟩⟩, ⟨⟨false,1056301187⟩,⟨false,1061016113⟩⟩,
        ⟨⟨true,108492278⟩,⟨true,107919967⟩⟩, ⟨⟨false,11153548⟩,⟨false,11222213⟩⟩,
        ⟨⟨true,1172036⟩,⟨true,1163749⟩⟩, ⟨⟨false,122334⟩,⟨false,123463⟩⟩,
        ⟨⟨true,13172⟩,⟨true,12868⟩⟩, ⟨⟨false,1285⟩,⟨false,1498⟩⟩, ⟨⟨true,260⟩,⟨true,63⟩⟩], [
        ⟨⟨false,11559708274597⟩,⟨false,11571980311905⟩⟩,
        ⟨⟨true,1097481363198⟩,⟨true,1095371112349⟩⟩,
        ⟨⟨false,106351222480⟩,⟨false,106646545998⟩⟩,
        ⟨⟨true,10576102025⟩,⟨true,10537970909⟩⟩, ⟨⟨false,1061901826⟩,⟨false,1066634105⟩⟩,
        ⟨⟨true,109079002⟩,⟨true,108504386⟩⟩, ⟨⟨false,11215026⟩,⟨false,11283979⟩⟩,
        ⟨⟨true,1178582⟩,⟨true,1170262⟩⟩, ⟨⟨false,123028⟩,⟨false,124163⟩⟩,
        ⟨⟨true,13248⟩,⟨true,12942⟩⟩, ⟨⟨false,1294⟩,⟨false,1508⟩⟩, ⟨⟨true,263⟩,⟨true,64⟩⟩,
        ⟨⟨true,60⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12347220376460⟩,⟨false,12359972338453⟩⟩, [
        ⟨⟨false,12293021860197⟩,⟨false,12305794594867⟩⟩,
        ⟨⟨true,1133174573307⟩,⟨true,1130988791162⟩⟩,
        ⟨⟨false,107958947038⟩,⟨false,108260499177⟩⟩,
        ⟨⟨true,10634796771⟩,⟨true,10596265311⟩⟩, ⟨⟨false,1062252451⟩,⟨false,1067003485⟩⟩,
        ⟨⟨true,108811259⟩,⟨true,108236535⟩⟩, ⟨⟨false,11170459⟩,⟨false,11239312⟩⟩,
        ⟨⟨true,1172980⟩,⟨true,1164632⟩⟩, ⟨⟨false,122358⟩,⟨false,123536⟩⟩,
        ⟨⟨true,13204⟩,⟨true,12852⟩⟩, ⟨⟨false,1269⟩,⟨false,1530⟩⟩, ⟨⟨true,292⟩,⟨true,47⟩⟩], [
        ⟨⟨false,12347220376460⟩,⟨false,12359972338453⟩⟩,
        ⟨⟨true,1138497275201⟩,⟨true,1136308784837⟩⟩,
        ⟨⟨false,108492295031⟩,⟨false,108794583357⟩⟩,
        ⟨⟨true,10689265847⟩,⟨true,10650612591⟩⟩, ⟨⟨false,1067861585⟩,⟨false,1072630001⟩⟩,
        ⟨⟨true,109398444⟩,⟨true,108821410⟩⟩, ⟨⟨false,11231962⟩,⟨false,11301101⟩⟩,
        ⟨⟨true,1179527⟩,⟨true,1171148⟩⟩, ⟨⟨false,123052⟩,⟨false,124237⟩⟩,
        ⟨⟨true,13280⟩,⟨true,12926⟩⟩, ⟨⟨false,1278⟩,⟨false,1540⟩⟩, ⟨⟨true,295⟩,⟨true,48⟩⟩,
        ⟨⟨true,76⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12831903616665⟩,⟨false,12844878973324⟩⟩, [
        ⟨⟨false,12777354815986⟩,⟨false,12790351751064⟩⟩,
        ⟨⟨true,1151495593705⟩,⟨true,1149270457271⟩⟩,
        ⟨⟨false,108657081955⟩,⟨false,108961363381⟩⟩,
        ⟨⟨true,10661906938⟩,⟨true,10623220895⟩⟩, ⟨⟨false,1063304006⟩,⟨false,1068063091⟩⟩,
        ⟨⟨true,108853090⟩,⟨true,108277937⟩⟩, ⟨⟨false,11172082⟩,⟨false,11241001⟩⟩,
        ⟨⟨true,1173070⟩,⟨true,1164672⟩⟩, ⟨⟨false,122342⟩,⟨false,123568⟩⟩,
        ⟨⟨true,13236⟩,⟨true,12836⟩⟩, ⟨⟨false,1253⟩,⟨false,1562⟩⟩, ⟨⟨true,324⟩,⟨true,31⟩⟩], [
        ⟨⟨false,12831903616665⟩,⟨false,12844878973324⟩⟩,
        ⟨⟨true,1156831814168⟩,⟨true,1154603975577⟩⟩,
        ⟨⟨false,109190957558⟩,⟨false,109495975942⟩⟩,
        ⟨⟨true,10716396865⟩,⟨true,10677588954⟩⟩, ⟨⟨false,1068913966⟩,⟨false,1073690438⟩⟩,
        ⟨⟨true,109440307⟩,⟨true,108862845⟩⟩, ⟨⟨false,11233587⟩,⟨false,11302790⟩⟩,
        ⟨⟨true,1179618⟩,⟨true,1171188⟩⟩, ⟨⟨false,123036⟩,⟨false,124269⟩⟩,
        ⟨⟨true,13312⟩,⟨true,12910⟩⟩, ⟨⟨false,1262⟩,⟨false,1572⟩⟩, ⟨⟨true,327⟩,⟨true,32⟩⟩,
        ⟨⟨true,92⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13127732698046⟩,⟨false,13140800491203⟩⟩, [
        ⟨⟨false,13073099830326⟩,⟨false,13086189507139⟩⟩,
        ⟨⟨true,1158444823129⟩,⟨true,1156199810036⟩⟩,
        ⟨⟨false,108824420574⟩,⟨false,109129629651⟩⟩,
        ⟨⟨true,10666092200⟩,⟨true,10627371510⟩⟩, ⟨⟨false,1063409345⟩,⟨false,1068169648⟩⟩,
        ⟨⟨true,108855874⟩,⟨true,108280645⟩⟩, ⟨⟨false,11172128⟩,⟨false,11241099⟩⟩,
        ⟨⟨true,1173102⟩,⟨true,1164656⟩⟩, ⟨⟨false,122326⟩,⟨false,123600⟩⟩,
        ⟨⟨true,13268⟩,⟨true,12820⟩⟩, ⟨⟨false,1237⟩,⟨false,1594⟩⟩, ⟨⟨true,356⟩,⟨true,15⟩⟩], [
        ⟨⟨false,13127732698046⟩,⟨false,13140800491203⟩⟩,
        ⟨⟨true,1163783127168⟩,⟨true,1161535413366⟩⟩,
        ⟨⟨false,109358349095⟩,⟨false,109664295257⟩⟩,
        ⟨⟨true,10720583506⟩,⟨true,10681740937⟩⟩, ⟨⟨false,1069019341⟩,⟨false,1073797031⟩⟩,
        ⟨⟨true,109443092⟩,⟨true,108865553⟩⟩, ⟨⟨false,11233633⟩,⟨false,11302888⟩⟩,
        ⟨⟨true,1179650⟩,⟨true,1171172⟩⟩, ⟨⟨false,123020⟩,⟨false,124301⟩⟩,
        ⟨⟨true,13344⟩,⟨true,12894⟩⟩, ⟨⟨false,1246⟩,⟨false,1604⟩⟩, ⟨⟨true,359⟩,⟨true,16⟩⟩,
        ⟨⟨true,108⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13306795684062⟩,⟨false,13319892859799⟩⟩, [
        ⟨⟨false,13252153898665⟩,⟨false,13265273020894⟩⟩,
        ⟨⟨true,1160072910405⟩,⟨true,1157817621482⟩⟩,
        ⟨⟨false,108842086636⟩,⟨false,109147507327⟩⟩,
        ⟨⟨true,10666308443⟩,⟨true,10627583930⟩⟩, ⟨⟨false,1063412027⟩,⟨false,1068172429⟩⟩,
        ⟨⟨true,108855937⟩,⟨true,108280660⟩⟩, ⟨⟨false,11172112⟩,⟨false,11241131⟩⟩,
        ⟨⟨true,1173134⟩,⟨true,1164640⟩⟩, ⟨⟨false,122310⟩,⟨false,123632⟩⟩,
        ⟨⟨true,13300⟩,⟨true,12804⟩⟩, ⟨⟨false,1221⟩,⟨false,1626⟩⟩, ⟨⟨true,388⟩,⟨false,1⟩⟩], [
        ⟨⟨false,13306795684062⟩,⟨false,13319892859799⟩⟩,
        ⟨⟨true,1165411321613⟩,⟨true,1163153331976⟩⟩,
        ⟨⟨false,109376016518⟩,⟨false,109682174306⟩⟩,
        ⟨⟨true,10720799766⟩,⟨true,10681953376⟩⟩, ⟨⟨false,1069022023⟩,⟨false,1073799813⟩⟩,
        ⟨⟨true,109443155⟩,⟨true,108865568⟩⟩, ⟨⟨false,11233617⟩,⟨false,11302920⟩⟩,
        ⟨⟨true,1179682⟩,⟨true,1171156⟩⟩, ⟨⟨false,123004⟩,⟨false,124333⟩⟩,
        ⟨⟨true,13376⟩,⟨true,12878⟩⟩, ⟨⟨false,1230⟩,⟨false,1636⟩⟩, ⟨⟨true,391⟩,⟨true,0⟩⟩,
        ⟨⟨true,124⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13414274454974⟩,⟨false,13427388266850⟩⟩, [
        ⟨⟨false,13359630153606⟩,⟨false,13372765938027⟩⟩,
        ⟨⟨true,1159494184594⟩,⟨true,1157232919642⟩⟩,
        ⟨⟨false,108847056358⟩,⟨false,109152549180⟩⟩,
        ⟨⟨true,10666260360⟩,⟨true,10627534821⟩⟩, ⟨⟨false,1063412508⟩,⟨false,1068172969⟩⟩,
        ⟨⟨true,108855952⟩,⟨true,108280627⟩⟩, ⟨⟨false,11172096⟩,⟨false,11241163⟩⟩,
        ⟨⟨true,1173151⟩,⟨true,1164609⟩⟩, ⟨⟨false,122294⟩,⟨false,123664⟩⟩,
        ⟨⟨true,13317⟩,⟨true,12773⟩⟩, ⟨⟨false,1205⟩,⟨false,1658⟩⟩, ⟨⟨true,405⟩,⟨false,32⟩⟩], [
        ⟨⟨false,13414274454974⟩,⟨false,13427388266850⟩⟩,
        ⟨⟨true,1164832571392⟩,⟨true,1162568605952⟩⟩,
        ⟨⟨false,109380986492⟩,⟨false,109687216415⟩⟩,
        ⟨⟨true,10720751682⟩,⟨true,10681904264⟩⟩, ⟨⟨false,1069022504⟩,⟨false,1073800353⟩⟩,
        ⟨⟨true,109443170⟩,⟨true,108865535⟩⟩, ⟨⟨false,11233601⟩,⟨false,11302952⟩⟩,
        ⟨⟨true,1179699⟩,⟨true,1171125⟩⟩, ⟨⟨false,122988⟩,⟨false,124365⟩⟩,
        ⟨⟨true,13393⟩,⟨true,12847⟩⟩, ⟨⟨false,1214⟩,⟨false,1668⟩⟩, ⟨⟨true,408⟩,⟨false,31⟩⟩,
        ⟨⟨true,140⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13478245772448⟩,⟨false,13491379606838⟩⟩, [
        ⟨⟨false,13423588127587⟩,⟨false,13436744002475⟩⟩,
        ⟨⟨true,1158219037113⟩,⟨true,1155953763639⟩⟩,
        ⟨⟨false,108873597543⟩,⟨false,109179239616⟩⟩,
        ⟨⟨true,10665685912⟩,⟨true,10626955561⟩⟩, ⟨⟨false,1063425358⟩,⟨false,1068185997⟩⟩,
        ⟨⟨true,108855679⟩,⟨true,108280302⟩⟩, ⟨⟨false,11172082⟩,⟨false,11241197⟩⟩,
        ⟨⟨true,1173167⟩,⟨true,1164577⟩⟩, ⟨⟨false,122278⟩,⟨false,123696⟩⟩,
        ⟨⟨true,13333⟩,⟨true,12741⟩⟩, ⟨⟨false,1189⟩,⟨false,1690⟩⟩, ⟨⟨true,421⟩,⟨false,64⟩⟩], [
        ⟨⟨false,13478245772448⟩,⟨false,13491379606838⟩⟩,
        ⟨⟨true,1163557135063⟩,⟨true,1161289161870⟩⟩,
        ⟨⟨false,109407534153⟩,⟨false,109713913321⟩⟩,
        ⟨⟨true,10720177087⟩,⟨true,10681324853⟩⟩, ⟨⟨false,1069035358⟩,⟨false,1073813386⟩⟩,
        ⟨⟨true,109442897⟩,⟨true,108865210⟩⟩, ⟨⟨false,11233587⟩,⟨false,11302986⟩⟩,
        ⟨⟨true,1179715⟩,⟨true,1171093⟩⟩, ⟨⟨false,122972⟩,⟨false,124397⟩⟩,
        ⟨⟨true,13409⟩,⟨true,12815⟩⟩, ⟨⟨false,1198⟩,⟨false,1700⟩⟩, ⟨⟨true,424⟩,⟨false,63⟩⟩,
        ⟨⟨true,156⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13516005516603⟩,⟨false,13529157310798⟩⟩, [
        ⟨⟨false,13461324907376⟩,⟨false,13474498811923⟩⟩,
        ⟨⟨true,1156914570238⟩,⟨true,1154646491088⟩⟩,
        ⟨⟨false,108919353607⟩,⟨false,109225171893⟩⟩,
        ⟨⟨true,10664057726⟩,⟨true,10625318485⟩⟩, ⟨⟨false,1063484076⟩,⟨false,1068245177⟩⟩,
        ⟨⟨true,108853556⟩,⟨true,108278113⟩⟩, ⟨⟨false,11172138⟩,⟨false,11241302⟩⟩,
        ⟨⟨true,1173183⟩,⟨true,1164545⟩⟩, ⟨⟨false,122262⟩,⟨false,123728⟩⟩,
        ⟨⟨true,13349⟩,⟨true,12709⟩⟩, ⟨⟨false,1173⟩,⟨false,1722⟩⟩, ⟨⟨true,437⟩,⟨false,96⟩⟩], [
        ⟨⟨false,13516005516603⟩,⟨false,13529157310798⟩⟩,
        ⟨⟨true,1162251851085⟩,⟨true,1159981073258⟩⟩,
        ⟨⟨false,109453319699⟩,⟨false,109759875085⟩⟩,
        ⟨⟨true,10718547824⟩,⟨true,10679686695⟩⟩, ⟨⟨false,1069094117⟩,⟨false,1073872605⟩⟩,
        ⟨⟨true,109440774⟩,⟨true,108863019⟩⟩, ⟨⟨false,11233643⟩,⟨false,11303091⟩⟩,
        ⟨⟨true,1179731⟩,⟨true,1171061⟩⟩, ⟨⟨false,122956⟩,⟨false,124429⟩⟩,
        ⟨⟨true,13425⟩,⟨true,12783⟩⟩, ⟨⟨false,1182⟩,⟨false,1732⟩⟩, ⟨⟨true,440⟩,⟨false,95⟩⟩,
        ⟨⟨true,172⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13538108654563⟩,⟨false,13551274654718⟩⟩, [
        ⟨⟨false,13483400962886⟩,⟨false,13496589128350⟩⟩,
        ⟨⟨true,1155826775607⟩,⟨true,1153556690394⟩⟩,
        ⟨⟨false,108973344242⟩,⟨false,109279333025⟩⟩,
        ⟨⟨true,10661358403⟩,⟨true,10622607236⟩⟩, ⟨⟨false,1063619984⟩,⟨false,1068381890⟩⟩,
        ⟨⟨true,108846687⟩,⟨true,108271148⟩⟩, ⟨⟨false,11172466⟩,⟨false,11241680⟩⟩,
        ⟨⟨true,1173189⟩,⟨true,1164503⟩⟩, ⟨⟨false,122246⟩,⟨false,123760⟩⟩,
        ⟨⟨true,13365⟩,⟨true,12677⟩⟩, ⟨⟨false,1157⟩,⟨false,1754⟩⟩, ⟨⟨true,453⟩,⟨false,128⟩⟩], [
        ⟨⟨false,13538108654563⟩,⟨false,13551274654718⟩⟩,
        ⟨⟨true,1161162702498⟩,⟨true,1158889919511⟩⟩,
        ⟨⟨false,109507378519⟩,⟨false,109814104437⟩⟩,
        ⟨⟨true,10715845044⟩,⟨true,10676971984⟩⟩, ⟨⟨false,1069230202⟩,⟨false,1074009496⟩⟩,
        ⟨⟨true,109433897⟩,⟨true,108856046⟩⟩, ⟨⟨false,11233971⟩,⟨false,11303470⟩⟩,
        ⟨⟨true,1179737⟩,⟨true,1171019⟩⟩, ⟨⟨false,122940⟩,⟨false,124461⟩⟩,
        ⟨⟨true,13441⟩,⟨true,12751⟩⟩, ⟨⟨false,1166⟩,⟨false,1764⟩⟩, ⟨⟨true,456⟩,⟨false,127⟩⟩,
        ⟨⟨true,188⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13550939638693⟩,⟨false,13564116086231⟩⟩, [
        ⟨⟨false,13496205478627⟩,⟨false,13509404128041⟩⟩,
        ⟨⟨true,1155006545484⟩,⟨true,1152734999189⟩⟩,
        ⟨⟨false,109026113956⟩,⟨false,109332252809⟩⟩,
        ⟨⟨true,10657948579⟩,⟨true,10619184103⟩⟩, ⟨⟨false,1063841263⟩,⟨false,1068604293⟩⟩,
        ⟨⟨true,108832286⟩,⟨true,108256615⟩⟩, ⟨⟨false,11173385⟩,⟨false,11242656⟩⟩,
        ⟨⟨true,1173152⟩,⟨true,1164417⟩⟩, ⟨⟨false,122230⟩,⟨false,123792⟩⟩,
        ⟨⟨true,13381⟩,⟨true,12645⟩⟩, ⟨⟨false,1141⟩,⟨false,1786⟩⟩, ⟨⟨true,469⟩,⟨false,160⟩⟩], [
        ⟨⟨false,13550939638693⟩,⟨false,13564116086231⟩⟩,
        ⟨⟨true,1160340762029⟩,⟨true,1158066518563⟩⟩,
        ⟨⟨false,109560259232⟩,⟨false,109867135305⟩⟩,
        ⟨⟨true,10712427983⟩,⟨true,10673541606⟩⟩, ⟨⟨false,1069451957⟩,⟨false,1074232375⟩⟩,
        ⟨⟨true,109419466⟩,⟨true,108841478⟩⟩, ⟨⟨false,11234893⟩,⟨false,11304448⟩⟩,
        ⟨⟨true,1179699⟩,⟨true,1170932⟩⟩, ⟨⟨false,122924⟩,⟨false,124493⟩⟩,
        ⟨⟨true,13457⟩,⟨true,12719⟩⟩, ⟨⟨false,1150⟩,⟨false,1796⟩⟩, ⟨⟨true,472⟩,⟨false,159⟩⟩,
        ⟨⟨true,204⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13558326282243⟩,⟨false,13571510043970⟩⟩, [
        ⟨⟨false,13503569048807⟩,⟨false,13516775033192⟩⟩,
        ⟨⟨true,1154425441972⟩,⟨true,1152152834521⟩⟩,
        ⟨⟨false,109072104797⟩,⟨false,109378368173⟩⟩,
        ⟨⟨true,10654298133⟩,⟨true,10615520397⟩⟩, ⟨⟨false,1064131844⟩,⟨false,1068896220⟩⟩,
        ⟨⟨true,108809110⟩,⟨true,108233266⟩⟩, ⟨⟨false,11175218⟩,⟨false,11244550⟩⟩,
        ⟨⟨true,1173028⟩,⟨true,1164243⟩⟩, ⟨⟨false,122216⟩,⟨false,123827⟩⟩,
        ⟨⟨true,13397⟩,⟨true,12613⟩⟩, ⟨⟨false,1125⟩,⟨false,1818⟩⟩, ⟨⟨true,485⟩,⟨false,192⟩⟩], [
        ⟨⟨false,13558326282243⟩,⟨false,13571510043970⟩⟩,
        ⟨⟨true,1159757827046⟩,⟨true,1157482522476⟩⟩,
        ⟨⟨false,109606395865⟩,⟨false,109913396601⟩⟩,
        ⟨⟨true,10708765899⟩,⟨true,10669866236⟩⟩, ⟨⟨false,1069743470⟩,⟨false,1074525237⟩⟩,
        ⟨⟨true,109396213⟩,⟨true,108818054⟩⟩, ⟨⟨false,11236732⟩,⟨false,11306346⟩⟩,
        ⟨⟨true,1179573⟩,⟨true,1170758⟩⟩, ⟨⟨false,122910⟩,⟨false,124528⟩⟩,
        ⟨⟨true,13473⟩,⟨true,12687⟩⟩, ⟨⟨false,1134⟩,⟨false,1828⟩⟩, ⟨⟨true,488⟩,⟨false,191⟩⟩,
        ⟨⟨true,220⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13562543397358⟩,⟨false,13575732095627⟩⟩, [
        ⟨⟨false,13507767565151⟩,⟨false,13520978495656⟩⟩,
        ⟨⟨true,1154031415464⟩,⟨true,1151758051474⟩⟩,
        ⟨⟨false,109109160373⟩,⟨false,109415523105⟩⟩,
        ⟨⟨true,10650806148⟩,⟨true,10612016155⟩⟩, ⟨⟨false,1064461593⟩,⟨false,1069227420⟩⟩,
        ⟨⟨true,108777930⟩,⟨true,108201878⟩⟩, ⟨⟨false,11178153⟩,⟨false,11247550⟩⟩,
        ⟨⟨true,1172771⟩,⟨true,1163935⟩⟩, ⟨⟨false,122219⟩,⟨false,123879⟩⟩,
        ⟨⟨true,13413⟩,⟨true,12581⟩⟩, ⟨⟨false,1109⟩,⟨false,1850⟩⟩, ⟨⟨true,501⟩,⟨false,224⟩⟩], [
        ⟨⟨false,13562543397358⟩,⟨false,13575732095627⟩⟩,
        ⟨⟨true,1159362047796⟩,⟨true,1157085986231⟩⟩,
        ⟨⟨false,109643616961⟩,⟨false,109950717232⟩⟩,
        ⟨⟨true,10705258250⟩,⟨true,10666346301⟩⟩, ⟨⟨false,1070074703⟩,⟨false,1074857927⟩⟩,
        ⟨⟨true,109364890⟩,⟨true,108786525⟩⟩, ⟨⟨false,11239682⟩,⟨false,11309361⟩⟩,
        ⟨⟨true,1179315⟩,⟨true,1170450⟩⟩, ⟨⟨false,122914⟩,⟨false,124580⟩⟩,
        ⟨⟨true,13489⟩,⟨true,12655⟩⟩, ⟨⟨false,1118⟩,⟨false,1860⟩⟩, ⟨⟨true,504⟩,⟨false,223⟩⟩,
        ⟨⟨true,236⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13564931015709⟩,⟨false,13578122950282⟩⟩, [
        ⟨⟨false,13510141036469⟩,⟨false,13523355205834⟩⟩,
        ⟨⟨true,1153773048506⟩,⟨true,1151499156501⟩⟩,
        ⟨⟨false,109137328931⟩,⟨false,109443768731⟩⟩,
        ⟨⟨true,10647730319⟩,⟨true,10608929642⟩⟩, ⟨⟨false,1064797962⟩,⟨false,1069565241⟩⟩,
        ⟨⟨true,108741105⟩,⟨true,108164826⟩⟩, ⟨⟨false,11182173⟩,⟨false,11251639⟩⟩,
        ⟨⟨true,1172350⟩,⟨true,1163466⟩⟩, ⟨⟨false,122243⟩,⟨false,123952⟩⟩,
        ⟨⟨true,13429⟩,⟨true,12549⟩⟩, ⟨⟨false,1093⟩,⟨false,1882⟩⟩, ⟨⟨true,517⟩,⟨false,256⟩⟩], [
        ⟨⟨false,13564931015709⟩,⟨false,13578122950282⟩⟩,
        ⟨⟨true,1159102136029⟩,⟨true,1156825545646⟩⟩,
        ⟨⟨false,109671954467⟩,⟨false,109979132019⟩⟩,
        ⟨⟨true,10702163914⟩,⟨true,10663241245⟩⟩, ⟨⟨false,1070413104⟩,⟨false,1075197784⟩⟩,
        ⟨⟨true,109327844⟩,⟨true,108749250⟩⟩, ⟨⟨false,11243725⟩,⟨false,11313476⟩⟩,
        ⟨⟨true,1178893⟩,⟨true,1169975⟩⟩, ⟨⟨false,122939⟩,⟨false,124653⟩⟩,
        ⟨⟨true,13505⟩,⟨true,12623⟩⟩, ⟨⟨false,1102⟩,⟨false,1892⟩⟩, ⟨⟨true,520⟩,⟨false,255⟩⟩,
        ⟨⟨true,252⟩,⟨false,520⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,775548380306⟩,⟨false,785365448411⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,775548380306⟩,⟨false,785365448411⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z95B1
