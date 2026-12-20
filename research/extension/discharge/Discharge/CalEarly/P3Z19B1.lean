import Discharge.CalEarly.P3Z19D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z19B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z19D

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

private def midA : Iv := ⟨⟨false,22414001102696⟩,⟨false,22416040294768⟩⟩
private def halfA : Iv := ⟨⟨false,4006710592674⟩,⟨false,4006773948486⟩⟩
private def midB : Iv := ⟨⟨false,30596383461893⟩,⟨false,30597434735835⟩⟩
private def halfB : Iv := ⟨⟨false,4174620492581⟩,⟨false,4175671766523⟩⟩
private def midDiff : Iv := ⟨⟨true,8182382359200⟩,⟨true,8181394441065⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133720921997⟩,⟨true,4133668677833⟩⟩,
    ⟨⟨false,131925922091⟩,⟨false,131926850181⟩⟩, ⟨⟨false,1167678887⟩,⟨false,1167769797⟩⟩,
    ⟨⟨true,13628554⟩,⟨true,13628421⟩⟩, ⟨⟨true,1036341⟩,⟨true,1036249⟩⟩,
    ⟨⟨false,10991⟩,⟨false,10995⟩⟩, ⟨⟨false,1336⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133665821862⟩,⟨false,4133723813907⟩⟩,
    ⟨⟨false,132862636781⟩,⟨false,132898661408⟩⟩, ⟨⟨false,1475267062⟩,⟨false,1475939571⟩⟩,
    ⟨⟨true,12795461⟩,⟨true,12782631⟩⟩, ⟨⟨true,1343931⟩,⟨true,1342643⟩⟩,
    ⟨⟨false,6043⟩,⟨false,6067⟩⟩, ⟨⟨false,2097⟩,⟨false,2106⟩⟩, ⟨⟨false,22⟩,⟨false,26⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1770619112981⟩,⟨false,1771198703041⟩⟩, [
        ⟨⟨false,1759515529855⟩,⟨false,1760100345381⟩⟩,
        ⟨⟨true,197293741144⟩,⟨true,197137837698⟩⟩,
        ⟨⟨false,22117900736⟩,⟨false,22145758110⟩⟩, ⟨⟨true,2489225779⟩,⟨true,2484905879⟩⟩,
        ⟨⟨false,279551781⟩,⟨false,280174591⟩⟩, ⟨⟨true,31577476⟩,⟨true,31491546⟩⟩,
        ⟨⟨false,3552188⟩,⟨false,3563729⟩⟩, ⟨⟨true,402731⟩,⟨true,401186⟩⟩,
        ⟨⟨false,45356⟩,⟨false,45583⟩⟩, ⟨⟨true,5186⟩,⟨true,5114⟩⟩,
        ⟨⟨false,557⟩,⟨false,611⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1770619112981⟩,⟨false,1771198703041⟩⟩,
        ⟨⟨true,198541229275⟩,⟨true,198385315003⟩⟩,
        ⟨⟨false,22258243003⟩,⟨false,22286170279⟩⟩, ⟨⟨true,2505051268⟩,⟨true,2500715588⟩⟩,
        ⟨⟨false,281335111⟩,⟨false,281960615⟩⟩, ⟨⟨true,31779305⟩,⟨true,31692971⟩⟩,
        ⟨⟨false,3574971⟩,⟨false,3586562⟩⟩, ⟨⟨true,405318⟩,⟨true,403768⟩⟩,
        ⟨⟨false,45648⟩,⟨false,45877⟩⟩, ⟨⟨true,5219⟩,⟨true,5148⟩⟩,
        ⟨⟨false,559⟩,⟨false,614⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3065231379150⟩,⟨false,3066185628437⟩⟩, [
        ⟨⟨false,3047968007285⟩,⟨false,3048931306049⟩⟩,
        ⟨⟨true,323057059032⟩,⟨true,322798120364⟩⟩,
        ⟨⟨false,34395763840⟩,⟨false,34440312818⟩⟩, ⟨⟨true,3693330467⟩,⟨true,3686712106⟩⟩,
        ⟨⟨false,397400034⟩,⟨false,398315035⟩⟩, ⟨⟨true,43189423⟩,⟨true,43068041⟩⟩,
        ⟨⟨false,4691334⟩,⟨false,4707070⟩⟩, ⟨⟨true,515514⟩,⟨true,513458⟩⟩,
        ⟨⟨false,56421⟩,⟨false,56745⟩⟩, ⟨⟨true,6313⟩,⟨true,6185⟩⟩,
        ⟨⟨false,640⟩,⟨false,746⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3065231379150⟩,⟨false,3066185628437⟩⟩,
        ⟨⟨true,324907456103⟩,⟨true,324648546980⟩⟩,
        ⟨⟨false,34595231345⟩,⟨false,34639879795⟩⟩, ⟨⟨true,3714970291⟩,⟨true,3708329866⟩⟩,
        ⟨⟨false,399754901⟩,⟨false,400673546⟩⟩, ⟨⟨true,43447718⟩,⟨true,43325805⟩⟩,
        ⟨⟨false,4719678⟩,⟨false,4735482⟩⟩, ⟨⟨true,518654⟩,⟨true,516589⟩⟩,
        ⟨⟨false,56768⟩,⟨false,57093⟩⟩, ⟨⟨true,6350⟩,⟨true,6224⟩⟩,
        ⟨⟨false,643⟩,⟨false,750⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4003986301161⟩,⟨false,4005176653706⟩⟩, [
        ⟨⟨false,3983487130807⟩,⟨false,3984689154512⟩⟩,
        ⟨⟨true,400722228624⟩,⟨true,400395506759⟩⟩,
        ⟨⟨false,40848599090⟩,⟨false,40902891790⟩⟩, ⟨⟨true,4232452747⟩,⟨true,4224669811⟩⟩,
        ⟨⟨false,442359552⟩,⟨false,443402174⟩⟩, ⟨⟨true,46969349⟩,⟨true,46834635⟩⟩,
        ⟨⟨false,5007629⟩,⟨false,5024736⟩⟩, ⟨⟨true,542285⟩,⟨true,540066⟩⟩,
        ⟨⟨false,58643⟩,⟨false,59027⟩⟩, ⟨⟨true,6528⟩,⟨true,6349⟩⟩,
        ⟨⟨false,632⟩,⟨false,786⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4003986301161⟩,⟨false,4005176653706⟩⟩,
        ⟨⟨true,402842347077⟩,⟨true,402515696160⟩⟩,
        ⟨⟨false,41070612039⟩,⟨false,41125015959⟩⟩, ⟨⟨true,4255983684⟩,⟨true,4248176395⟩⟩,
        ⟨⟨false,444873040⟩,⟨false,445919615⟩⟩, ⟨⟨true,47241028⟩,⟨true,47105752⟩⟩,
        ⟨⟨false,5037097⟩,⟨false,5054279⟩⟩, ⟨⟨true,545520⟩,⟨true,543294⟩⟩,
        ⟨⟨false,58999⟩,⟨false,59384⟩⟩, ⟨⟨true,6565⟩,⟨true,6389⟩⟩,
        ⟨⟨false,635⟩,⟨false,791⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4679077857030⟩,⟨false,4680412450659⟩⟩, [
        ⟨⟨false,4656997940978⟩,⟨false,4658345888141⟩⟩,
        ⟨⟨true,446763814855⟩,⟨true,446392574884⟩⟩,
        ⟨⟨false,44001901711⟩,⟨false,44061696863⟩⟩, ⟨⟨true,4449985989⟩,⟨true,4441650098⟩⟩,
        ⟨⟨false,457344543⟩,⟨false,458437817⟩⟩, ⟨⟨true,48012328⟩,⟨true,47873183⟩⟩,
        ⟨⟨false,5079840⟩,⟨false,5097351⟩⟩, ⟨⟨true,547377⟩,⟨true,545084⟩⟩,
        ⟨⟨false,58970⟩,⟨false,59406⟩⟩, ⟨⟨true,6577⟩,⟨true,6350⟩⟩,
        ⟨⟨false,616⟩,⟨false,818⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4679077857030⟩,⟨false,4680412450659⟩⟩,
        ⟨⟨true,448992677873⟩,⟨true,448621536752⟩⟩,
        ⟨⟨false,44231426708⟩,⟨false,44291337404⟩⟩, ⟨⟨true,4474038311⟩,⟨true,4465677321⟩⟩,
        ⟨⟨false,459894238⟩,⟨false,460991551⟩⟩, ⟨⟨true,48286542⟩,⟨true,48146826⟩⟩,
        ⟨⟨false,5109486⟩,⟨false,5127070⟩⟩, ⟨⟨true,550624⟩,⟨true,548322⟩⟩,
        ⟨⟨false,59327⟩,⟨false,59763⟩⟩, ⟨⟨true,6614⟩,⟨true,6390⟩⟩,
        ⟨⟨false,619⟩,⟨false,823⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5160549887289⟩,⟨false,5161969153966⟩⟩, [
        ⟨⟨false,5137773943779⟩,⟨false,5139207561083⟩⟩,
        ⟨⟨true,472550389929⟩,⟨true,472149889690⟩⟩,
        ⟨⟨false,45390448556⟩,⟨false,45453206482⟩⟩, ⟨⟨true,4525533858⟩,⟨true,4516959091⟩⟩,
        ⟨⟨false,461452888⟩,⟨false,462563653⟩⟩, ⟨⟨true,48238935⟩,⟨true,48098550⟩⟩,
        ⟨⟨false,5092254⟩,⟨false,5109878⟩⟩, ⟨⟨true,548094⟩,⟨true,545749⟩⟩,
        ⟨⟨false,58984⟩,⟨false,59468⟩⟩, ⟨⟨true,6609⟩,⟨true,6334⟩⟩,
        ⟨⟨false,600⟩,⟨false,850⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5160549887289⟩,⟨false,5161969153966⟩⟩,
        ⟨⟨true,474816988153⟩,⟨true,474416601235⟩⟩,
        ⟨⟨false,45622032926⟩,⟨false,45684907849⟩⟩, ⟨⟨true,4549699364⟩,⟨true,4541099288⟩⟩,
        ⟨⟨false,464008812⟩,⟨false,465123633⟩⟩, ⟨⟨true,48513496⟩,⟨true,48372541⟩⟩,
        ⟨⟨false,5121917⟩,⟨false,5139619⟩⟩, ⟨⟨true,551341⟩,⟨true,548988⟩⟩,
        ⟨⟨false,59341⟩,⟨false,59826⟩⟩, ⟨⟨true,6646⟩,⟨true,6374⟩⟩,
        ⟨⟨false,603⟩,⟨false,855⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5501097145661⟩,⟨false,5502563445623⟩⟩, [
        ⟨⟨false,5478061430913⟩,⟨false,5479542610398⟩⟩,
        ⟨⟨true,485768142827⟩,⟨true,485348333687⟩⟩,
        ⟨⟨false,45908515941⟩,⟨false,45972752415⟩⟩, ⟨⟨true,4546190233⟩,⟨true,4537526738⟩⟩,
        ⟨⟨false,462278189⟩,⟨false,463393804⟩⟩, ⟨⟨true,48272645⟩,⟨true,48131982⟩⟩,
        ⟨⟨false,5093600⟩,⟨false,5111281⟩⟩, ⟨⟨true,548174⟩,⟨true,545780⟩⟩,
        ⟨⟨false,58968⟩,⟨false,59500⟩⟩, ⟨⟨true,6641⟩,⟨true,6318⟩⟩,
        ⟨⟨false,584⟩,⟨false,882⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5501097145661⟩,⟨false,5502563445623⟩⟩,
        ⟨⟨true,488045048441⟩,⟨true,487625358218⟩⟩,
        ⟨⟨false,46140514135⟩,⟨false,46204868025⟩⟩, ⟨⟨true,4570372557⟩,⟨true,4561683707⟩⟩,
        ⟨⟨false,464834798⟩,⟨false,465954476⟩⟩, ⟨⟨true,48547238⟩,⟨true,48406002⟩⟩,
        ⟨⟨false,5123263⟩,⟨false,5141024⟩⟩, ⟨⟨true,551421⟩,⟨true,549019⟩⟩,
        ⟨⟨false,59325⟩,⟨false,59858⟩⟩, ⟨⟨true,6678⟩,⟨true,6358⟩⟩,
        ⟨⟨false,587⟩,⟨false,887⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5739978168856⟩,⟨false,5741468453800⟩⟩, [
        ⟨⟨false,5716871614001⟩,⟨false,5718377008561⟩⟩,
        ⟨⟨true,491495710043⟩,⟨true,491063064483⟩⟩,
        ⟨⟨false,46049623991⟩,⟨false,46114497815⟩⟩, ⟨⟨true,4549797739⟩,⟨true,4541109452⟩⟩,
        ⟨⟨false,462371358⟩,⟨false,463487887⟩⟩, ⟨⟨true,48275169⟩,⟨true,48134435⟩⟩,
        ⟨⟨false,5093643⟩,⟨false,5111372⟩⟩, ⟨⟨true,548206⟩,⟨true,545764⟩⟩,
        ⟨⟨false,58952⟩,⟨false,59532⟩⟩, ⟨⟨true,6673⟩,⟨true,6302⟩⟩,
        ⟨⟨false,568⟩,⟨false,914⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5739978168856⟩,⟨false,5741468453800⟩⟩,
        ⟨⟨true,493774412886⟩,⟨true,493341887501⟩⟩,
        ⟨⟨false,46281668960⟩,⟨false,46346660291⟩⟩, ⟨⟨true,4573981310⟩,⟨true,4565267665⟩⟩,
        ⟨⟨false,464928002⟩,⟨false,466048592⟩⟩, ⟨⟨true,48549763⟩,⟨true,48408457⟩⟩,
        ⟨⟨false,5123306⟩,⟨false,5141115⟩⟩, ⟨⟨true,551453⟩,⟨true,549003⟩⟩,
        ⟨⟨false,59309⟩,⟨false,59890⟩⟩, ⟨⟨true,6710⟩,⟨true,6342⟩⟩,
        ⟨⟨false,571⟩,⟨false,919⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5906160118301⟩,⟨false,5907660830654⟩⟩, [
        ⟨⟨false,5883045222944⟩,⟨false,5884561099151⟩⟩,
        ⟨⟨true,493000978767⟩,⟨true,492559710121⟩⟩,
        ⟨⟨false,46066159980⟩,⟨false,46131214069⟩⟩, ⟨⟨true,4550003307⟩,⟨true,4541311697⟩⟩,
        ⟨⟨false,462373962⟩,⟨false,463490584⟩⟩, ⟨⟨true,48275232⟩,⟨true,48134450⟩⟩,
        ⟨⟨false,5093627⟩,⟨false,5111404⟩⟩, ⟨⟨true,548238⟩,⟨true,545748⟩⟩,
        ⟨⟨false,58936⟩,⟨false,59564⟩⟩, ⟨⟨true,6705⟩,⟨true,6286⟩⟩,
        ⟨⟨false,552⟩,⟨false,946⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5906160118301⟩,⟨false,5907660830654⟩⟩,
        ⟨⟨true,495279783576⟩,⟨true,494838635091⟩⟩,
        ⟨⟨false,46298206267⟩,⟨false,46363377876⟩⟩, ⟨⟨true,4574186896⟩,⟨true,4565469928⟩⟩,
        ⟨⟨false,464930606⟩,⟨false,466051289⟩⟩, ⟨⟨true,48549826⟩,⟨true,48408472⟩⟩,
        ⟨⟨false,5123290⟩,⟨false,5141147⟩⟩, ⟨⟨true,551485⟩,⟨true,548987⟩⟩,
        ⟨⟨false,59293⟩,⟨false,59922⟩⟩, ⟨⟨true,6742⟩,⟨true,6326⟩⟩,
        ⟨⟨false,555⟩,⟨false,951⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6020810603227⟩,⟨false,6022318467609⟩⟩, [
        ⟨⟨false,5997692591217⟩,⟨false,5999215646841⟩⟩,
        ⟨⟨true,492320812595⟩,⟨true,491873665116⟩⟩,
        ⟨⟨false,46072326151⟩,⟨false,46137459428⟩⟩, ⟨⟨true,4549940262⟩,⟨true,4541247453⟩⟩,
        ⟨⟨false,462374633⟩,⟨false,463491319⟩⟩, ⟨⟨true,48275245⟩,⟨true,48134415⟩⟩,
        ⟨⟨false,5093611⟩,⟨false,5111436⟩⟩, ⟨⟨true,548255⟩,⟨true,545717⟩⟩,
        ⟨⟨false,58920⟩,⟨false,59596⟩⟩, ⟨⟨true,6722⟩,⟨true,6255⟩⟩,
        ⟨⟨false,536⟩,⟨false,978⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6020810603227⟩,⟨false,6022318467609⟩⟩,
        ⟨⟨true,494599585443⟩,⟨true,494152558403⟩⟩,
        ⟨⟨false,46304372786⟩,⟨false,46369623586⟩⟩, ⟨⟨true,4574123848⟩,⟨true,4565405677⟩⟩,
        ⟨⟨false,464931277⟩,⟨false,466052024⟩⟩, ⟨⟨true,48549839⟩,⟨true,48408437⟩⟩,
        ⟨⟨false,5123274⟩,⟨false,5141179⟩⟩, ⟨⟨true,551502⟩,⟨true,548956⟩⟩,
        ⟨⟨false,59277⟩,⟨false,59954⟩⟩, ⟨⟨true,6759⟩,⟨true,6295⟩⟩,
        ⟨⟨false,539⟩,⟨false,983⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6099254054255⟩,⟨false,6100770105418⟩⟩, [
        ⟨⟨false,6076117946494⟩,⟨false,6077649266423⟩⟩,
        ⟨⟨true,490674678578⟩,⟨true,490223457883⟩⟩,
        ⟨⟨false,46108354160⟩,⟨false,46173649712⟩⟩, ⟨⟨true,4549121488⟩,⟨true,4540423005⟩⟩,
        ⟨⟨false,462393853⟩,⟨false,463510745⟩⟩, ⟨⟨true,48274803⟩,⟨true,48133922⟩⟩,
        ⟨⟨false,5093601⟩,⟨false,5111474⟩⟩, ⟨⟨true,548271⟩,⟨true,545685⟩⟩,
        ⟨⟨false,58904⟩,⟨false,59628⟩⟩, ⟨⟨true,6738⟩,⟨true,6223⟩⟩,
        ⟨⟨false,520⟩,⟨false,1010⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6099254054255⟩,⟨false,6100770105418⟩⟩,
        ⟨⟨true,492953040050⟩,⟨true,492501940827⟩⟩,
        ⟨⟨false,46340410463⟩,⟨false,46405823533⟩⟩, ⟨⟨true,4573304841⟩,⟨true,4564580996⟩⟩,
        ⟨⟨false,464950503⟩,⟨false,466071456⟩⟩, ⟨⟨true,48549397⟩,⟨true,48407944⟩⟩,
        ⟨⟨false,5123264⟩,⟨false,5141217⟩⟩, ⟨⟨true,551518⟩,⟨true,548924⟩⟩,
        ⟨⟨false,59261⟩,⟨false,59986⟩⟩, ⟨⟨true,6775⟩,⟨true,6263⟩⟩,
        ⟨⟨false,523⟩,⟨false,1015⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6152481467939⟩,⟨false,6154005325442⟩⟩, [
        ⟨⟨false,6129310065153⟩,⟨false,6130849281907⟩⟩,
        ⟨⟨true,488753770749⟩,⟨true,488299690144⟩⟩,
        ⟨⟨false,46178731334⟩,⟨false,46244222305⟩⟩, ⟨⟨true,4546506644⟩,⟨true,4537797500⟩⟩,
        ⟨⟨false,462492293⟩,⟨false,463609771⟩⟩, ⟨⟨true,48271071⟩,⟨true,48130115⟩⟩,
        ⟨⟨false,5093722⟩,⟨false,5111643⟩⟩, ⟨⟨true,548287⟩,⟨true,545653⟩⟩,
        ⟨⟨false,58888⟩,⟨false,59660⟩⟩, ⟨⟨true,6754⟩,⟨true,6191⟩⟩,
        ⟨⟨false,504⟩,⟨false,1042⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6152481467939⟩,⟨false,6154005325442⟩⟩,
        ⟨⟨true,491030820837⟩,⟨true,490576863358⟩⟩,
        ⟨⟨false,46410837024⟩,⟨false,46476445507⟩⟩, ⟨⟨true,4570688111⟩,⟨true,4561953608⟩⟩,
        ⟨⟨false,465049015⟩,⟨false,466170553⟩⟩, ⟨⟨true,48545662⟩,⟨true,48404136⟩⟩,
        ⟨⟨false,5123385⟩,⟨false,5141386⟩⟩, ⟨⟨true,551534⟩,⟨true,548892⟩⟩,
        ⟨⟨false,59245⟩,⟨false,60018⟩⟩, ⟨⟨true,6791⟩,⟨true,6231⟩⟩,
        ⟨⟨false,507⟩,⟨false,1047⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6188300340608⟩,⟨false,6189830977382⟩⟩, [
        ⟨⟨false,6165081403913⟩,⟨false,6166627483719⟩⟩,
        ⟨⟨true,486918683991⟩,⟨true,486462572299⟩⟩,
        ⟨⟨false,46273553235⟩,⟨false,46339238874⟩⟩, ⟨⟨true,4541571726⟩,⟨true,4532848053⟩⟩,
        ⟨⟨false,462750917⟩,⟨false,463869427⟩⟩, ⟨⟨true,48257446⟩,⟨true,48116377⟩⟩,
        ⟨⟨false,5094423⟩,⟨false,5112396⟩⟩, ⟨⟨true,548272⟩,⟨true,545590⟩⟩,
        ⟨⟨false,58872⟩,⟨false,59692⟩⟩, ⟨⟨true,6770⟩,⟨true,6159⟩⟩,
        ⟨⟨false,488⟩,⟨false,1074⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6188300340608⟩,⟨false,6189830977382⟩⟩,
        ⟨⟨true,489193260317⟩,⟨true,488737273673⟩⟩,
        ⟨⟨false,46505788579⟩,⟨false,46571591744⟩⟩, ⟨⟨true,4565746349⟩,⟨true,4556997313⟩⟩,
        ⟨⟨false,465308002⟩,⟨false,466430576⟩⟩, ⟨⟨true,48532018⟩,⟨true,48390377⟩⟩,
        ⟨⟨false,5124086⟩,⟨false,5142141⟩⟩, ⟨⟨true,551519⟩,⟨true,548829⟩⟩,
        ⟨⟨false,59229⟩,⟨false,60050⟩⟩, ⟨⟨true,6807⟩,⟨true,6199⟩⟩,
        ⟨⟨false,491⟩,⟨false,1079⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6212205207903⟩,⟨false,6213741394947⟩⟩, [
        ⟨⟨false,6188933082347⟩,⟨false,6190484781106⟩⟩,
        ⟨⟨true,485331292210⟩,⟨true,484873725644⟩⟩,
        ⟨⟨false,46379653766⟩,⟨false,46445515793⟩⟩, ⟨⟨true,4534449202⟩,⟨true,4525708613⟩⟩,
        ⟨⟨false,463231092⟩,⟨false,464351108⟩⟩, ⟨⟨true,48224959⟩,⟨true,48083720⟩⟩,
        ⟨⟨false,5096610⟩,⟨false,5114640⟩⟩, ⟨⟨true,548145⟩,⟨true,545415⟩⟩,
        ⟨⟨false,58858⟩,⟨false,59726⟩⟩, ⟨⟨true,6786⟩,⟨true,6127⟩⟩,
        ⟨⟨false,472⟩,⟨false,1106⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6212205207903⟩,⟨false,6213741394947⟩⟩,
        ⟨⟨true,487602298064⟩,⟨true,487144858356⟩⟩,
        ⟨⟨false,46612129832⟩,⟨false,46678109424⟩⟩, ⟨⟨true,4558607526⟩,⟨true,4549841559⟩⟩,
        ⟨⟨false,465789285⟩,⟨false,466913367⟩⟩, ⟨⟨true,48499456⟩,⟨true,48357643⟩⟩,
        ⟨⟨false,5126278⟩,⟨false,5144391⟩⟩, ⟨⟨true,551392⟩,⟨true,548653⟩⟩,
        ⟨⟨false,59215⟩,⟨false,60084⟩⟩, ⟨⟨true,6823⟩,⟨true,6167⟩⟩,
        ⟨⟨false,475⟩,⟨false,1111⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6228027107909⟩,⟨false,6229567652435⟩⟩, [
        ⟨⟨false,6204701833241⟩,⟨false,6206257941247⟩⟩,
        ⟨⟨true,484040335517⟩,⟨true,483581712165⟩⟩,
        ⟨⟨false,46485644015⟩,⟨false,46551657272⟩⟩, ⟨⟨true,4525721959⟩,⟨true,4516963729⟩⟩,
        ⟨⟨false,463951759⟩,⟨false,465073668⟩⟩, ⟨⟨true,48165301⟩,⟨true,48023825⟩⟩,
        ⟨⟨false,5101542⟩,⟨false,5119640⟩⟩, ⟨⟨true,547756⟩,⟨true,544975⟩⟩,
        ⟨⟨false,58869⟩,⟨false,59785⟩⟩, ⟨⟨true,6802⟩,⟨true,6095⟩⟩,
        ⟨⟨false,456⟩,⟨false,1138⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6228027107909⟩,⟨false,6229567652435⟩⟩,
        ⟨⟨true,486306965029⟩,⟨true,485848470202⟩⟩,
        ⟨⟨false,46718481467⟩,⟨false,46784612373⟩⟩, ⟨⟨true,4549850354⟩,⟨true,4541066726⟩⟩,
        ⟨⟨false,466512438⟩,⟨false,467638414⟩⟩, ⟨⟨true,48439590⟩,⟨true,48297543⟩⟩,
        ⟨⟨false,5131228⟩,⟨false,5149408⟩⟩, ⟨⟨true,551001⟩,⟨true,548212⟩⟩,
        ⟨⟨false,59226⟩,⟨false,60143⟩⟩, ⟨⟨true,6839⟩,⟨true,6135⟩⟩,
        ⟨⟨false,459⟩,⟨false,1143⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6238412641322⟩,⟨false,6239956498283⟩⟩, [
        ⟨⟨false,6215038225928⟩,⟨false,6216597682756⟩⟩,
        ⟨⟨true,483035167394⟩,⟨true,482575762291⟩⟩,
        ⟨⟨false,46583591978⟩,⟨false,46649730260⟩⟩, ⟨⟨true,4516157791⟩,⟨true,4507382486⟩⟩,
        ⟨⟨false,464887586⟩,⟨false,466011639⟩⟩, ⟨⟨true,48073568⟩,⟨true,47931791⟩⟩,
        ⟨⟨false,5110533⟩,⟨false,5128708⟩⟩, ⟨⟨true,546892⟩,⟨true,544058⟩⟩,
        ⟨⟨false,58932⟩,⟨false,59896⟩⟩, ⟨⟨true,6818⟩,⟨true,6063⟩⟩,
        ⟨⟨false,440⟩,⟨false,1170⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6238412641322⟩,⟨false,6239956498283⟩⟩,
        ⟨⟨true,485296998435⟩,⟨true,484837723089⟩⟩,
        ⟨⟨false,46816898943⟩,⟨false,46883155004⟩⟩, ⟨⟨true,4540240152⟩,⟨true,4531439411⟩⟩,
        ⟨⟨false,467452786⟩,⟨false,468580913⟩⟩, ⟨⟨true,48347409⟩,⟨true,48205061⟩⟩,
        ⟨⟨false,5140264⟩,⟨false,5158522⟩⟩, ⟨⟨true,550132⟩,⟨true,547293⟩⟩,
        ⟨⟨false,59289⟩,⟨false,60255⟩⟩, ⟨⟨true,6855⟩,⟨true,6103⟩⟩,
        ⟨⟨false,443⟩,⟨false,1175⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6245173422069⟩,⟨false,6246719731812⟩⟩, [
        ⟨⟨false,6221756115371⟩,⟨false,6223318048893⟩⟩,
        ⟨⟨true,482278162822⟩,⟨true,481818181900⟩⟩,
        ⟨⟨false,46669026223⟩,⟨false,46735265071⟩⟩, ⟨⟨true,4506500997⟩,⟨true,4497710009⟩⟩,
        ⟨⟨false,465980795⟩,⟨false,467107136⟩⟩, ⟨⟨true,47949635⟩,⟨true,47807510⟩⟩,
        ⟨⟨false,5124586⟩,⟨false,5142849⟩⟩, ⟨⟨true,545315⟩,⟨true,542429⟩⟩,
        ⟨⟨false,59091⟩,⟨false,60105⟩⟩, ⟨⟨true,6821⟩,⟨true,6018⟩⟩,
        ⟨⟨false,424⟩,⟨false,1202⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6245173422069⟩,⟨false,6246719731812⟩⟩,
        ⟨⟨true,484535145658⟩,⟨true,484075295179⟩⟩,
        ⟨⟨false,46902882044⟩,⟨false,46969238845⟩⟩, ⟨⟨true,4530521123⟩,⟨true,4521704657⟩⟩,
        ⟨⟨false,468553061⟩,⟨false,469683486⟩⟩, ⟨⟨true,48222670⟩,⟨true,48079973⟩⟩,
        ⟨⟨false,5154409⟩,⟨false,5172755⟩⟩, ⟨⟨true,548544⟩,⟨true,545652⟩⟩,
        ⟨⟨false,59450⟩,⟨false,60464⟩⟩, ⟨⟨true,6858⟩,⟨true,6058⟩⟩,
        ⟨⟨false,427⟩,⟨false,1207⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5654104183299⟩,⟨false,5660932770338⟩⟩, [
        ⟨⟨false,5618173211429⟩,⟨false,5625008669015⟩⟩,
        ⟨⟨true,634752147367⟩,⟨true,633482552761⟩⟩,
        ⟨⟨false,71525059960⟩,⟨false,71725486630⟩⟩, ⟨⟨true,8115688080⟩,⟨true,8086488487⟩⟩,
        ⟨⟨false,915446921⟩,⟨false,919502769⟩⟩, ⟨⟨true,104315580⟩,⟨true,103769628⟩⟩,
        ⟨⟨false,11777755⟩,⟨false,11849661⟩⟩, ⟨⟨true,1347782⟩,⟨true,1338432⟩⟩,
        ⟨⟨false,152275⟩,⟨false,153502⟩⟩, ⟨⟨true,17521⟩,⟨true,17331⟩⟩,
        ⟨⟨false,1953⟩,⟨false,2022⟩⟩, ⟨⟨true,255⟩,⟨true,199⟩⟩], [
        ⟨⟨false,5654104183299⟩,⟨false,5660932770338⟩⟩,
        ⟨⟨true,638816969904⟩,⟨true,637544873698⟩⟩,
        ⟨⟨false,71984946793⟩,⟨false,72186032638⟩⟩, ⟨⟨true,8167936450⟩,⟨true,8138618963⟩⟩,
        ⟨⟨false,921363740⟩,⟨false,925437929⟩⟩, ⟨⟨true,104990642⟩,⟨true,104442034⟩⟩,
        ⟨⟨false,11854261⟩,⟨false,11926539⟩⟩, ⟨⟨true,1356544⟩,⟨true,1347150⟩⟩,
        ⟨⟨false,153270⟩,⟨false,154502⟩⟩, ⟨⟨true,17634⟩,⟨true,17444⟩⟩,
        ⟨⟨false,1967⟩,⟨false,2037⟩⟩, ⟨⟨true,257⟩,⟨true,201⟩⟩, ⟨⟨true,1⟩,⟨false,52⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9206205985801⟩,⟨false,9216797127153⟩⟩, [
        ⟨⟨false,9153109635039⟩,⟨false,9163715436497⟩⟩,
        ⟨⟨true,982766478894⟩,⟨true,980827607039⟩⟩,
        ⟨⟨false,105716581146⟩,⟨false,106012770549⟩⟩,
        ⟨⟨true,11499785300⟩,⟨true,11458149056⟩⟩, ⟨⟨false,1248509809⟩,⟨false,1254094582⟩⟩,
        ⟨⟨true,137454492⟩,⟨true,136727031⟩⟩, ⟨⟨false,15044450⟩,⟨false,15137417⟩⟩,
        ⟨⟨true,1674520⟩,⟨true,1662741⟩⟩, ⟨⟨false,184508⟩,⟨false,186040⟩⟩,
        ⟨⟨true,20788⟩,⟨true,20520⟩⟩, ⟨⟨false,2248⟩,⟨false,2369⟩⟩, ⟨⟨true,314⟩,⟨true,204⟩⟩], [
        ⟨⟨false,9206205985801⟩,⟨false,9216797127153⟩⟩,
        ⟨⟨true,988524742267⟩,⟨true,986582636678⟩⟩,
        ⟨⟨false,106343680228⟩,⟨false,106640751604⟩⟩,
        ⟨⟨true,11568617039⟩,⟨true,11526825744⟩⟩, ⟨⟨false,1256066690⟩,⟨false,1261675007⟩⟩,
        ⟨⟨true,138293053⟩,⟨true,137562267⟩⟩, ⟨⟨false,15137148⟩,⟨false,15230571⟩⟩,
        ⟨⟨true,1684907⟩,⟨true,1673071⟩⟩, ⟨⟨false,185668⟩,⟨false,187204⟩⟩,
        ⟨⟨true,20918⟩,⟨true,20648⟩⟩, ⟨⟨false,2262⟩,⟨false,2388⟩⟩, ⟨⟨true,316⟩,⟨true,206⟩⟩,
        ⟨⟨true,17⟩,⟨false,84⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11417752103521⟩,⟨false,11430357627032⟩⟩, [
        ⟨⟨false,11356893109875⟩,⟨false,11369519185166⟩⟩,
        ⟨⟨true,1167522723750⟩,⟨true,1165237636349⟩⟩,
        ⟨⟨false,121186376753⟩,⟨false,121526755378⟩⟩,
        ⟨⟨true,12805722690⟩,⟨true,12759072472⟩⟩, ⟨⟨false,1358174265⟩,⟨false,1364293211⟩⟩,
        ⟨⟨true,146775504⟩,⟨true,145993276⟩⟩, ⟨⟨false,15829207⟩,⟨false,15927667⟩⟩,
        ⟨⟨true,1741683⟩,⟨true,1729339⟩⟩, ⟨⟨false,190153⟩,⟨false,191782⟩⟩,
        ⟨⟨true,21300⟩,⟨true,20980⟩⟩, ⟨⟨false,2263⟩,⟨false,2437⟩⟩, ⟨⟨true,346⟩,⟨true,188⟩⟩], [
        ⟨⟨false,11417752103521⟩,⟨false,11430357627032⟩⟩,
        ⟨⟨true,1173933942090⟩,⟨true,1171645465560⟩⟩,
        ⟨⟨false,121868505552⟩,⟨false,122209835110⟩⟩,
        ⟨⟨true,12879214916⟩,⟨true,12832399013⟩⟩, ⟨⟨false,1366124955⟩,⟨false,1372268753⟩⟩,
        ⟨⟨true,147647639⟩,⟨true,146861943⟩⟩, ⟨⟨false,15924748⟩,⟨false,16023681⟩⟩,
        ⟨⟨true,1752315⟩,⟨true,1739909⟩⟩, ⟨⟨false,191334⟩,⟨false,192965⟩⟩,
        ⟨⟨true,21432⟩,⟨true,21109⟩⟩, ⟨⟨false,2277⟩,⟨false,2456⟩⟩, ⟨⟨true,348⟩,⟨true,190⟩⟩,
        ⟨⟨true,33⟩,⟨false,116⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12782321395620⟩,⟨false,12795967435499⟩⟩, [
        ⟨⟨false,12718198043715⟩,⟨false,12731868353499⟩⟩,
        ⟨⟨true,1261643624121⟩,⟨true,1259182244941⟩⟩,
        ⟨⟨false,127693661985⟩,⟨false,128053640648⟩⟩,
        ⟨⟨true,13259992093⟩,⟨true,13211453693⟩⟩, ⟨⟨false,1389734875⟩,⟨false,1396023084⟩⟩,
        ⟨⟨true,148999469⟩,⟨true,148202673⟩⟩, ⟨⟨false,15984374⟩,⟨false,16084082⟩⟩,
        ⟨⟨true,1752736⟩,⟨true,1740255⟩⟩, ⟨⟨false,190901⟩,⟨false,192587⟩⟩,
        ⟨⟨true,21381⟩,⟨true,21010⟩⟩, ⟨⟨false,2247⟩,⟨false,2469⟩⟩, ⟨⟨true,378⟩,⟨true,172⟩⟩], [
        ⟨⟨false,12782321395620⟩,⟨false,12795967435499⟩⟩,
        ⟨⟨true,1268281784771⟩,⟨true,1265817010968⟩⟩,
        ⟨⟨false,128391623244⟩,⟨false,128752572049⟩⟩,
        ⟨⟨true,13334595376⟩,⟨true,13285888600⟩⟩, ⟨⟨false,1397763410⟩,⟨false,1404076765⟩⟩,
        ⟨⟨true,149877117⟩,⟨true,149076825⟩⟩, ⟨⟨false,16080303⟩,⟨false,16180486⟩⟩,
        ⟨⟨true,1763395⟩,⟨true,1750854⟩⟩, ⟨⟨false,192083⟩,⟨false,193771⟩⟩,
        ⟨⟨true,21513⟩,⟨true,21139⟩⟩, ⟨⟨false,2261⟩,⟨false,2488⟩⟩, ⟨⟨true,380⟩,⟨true,174⟩⟩,
        ⟨⟨true,49⟩,⟨false,148⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13616740393805⟩,⟨false,13630898996090⟩⟩, [
        ⟨⟨false,13551379217947⟩,⟨false,13565564121749⟩⟩,
        ⟨⟨true,1306937757477⟩,⟨true,1304387858834⟩⟩,
        ⟨⟨false,130161284083⟩,⟨false,130529500029⟩⟩,
        ⟨⟨true,13396129208⟩,⟨true,13346946097⟩⟩, ⟨⟨false,1397216630⟩,⟨false,1403551396⟩⟩,
        ⟨⟨true,149418068⟩,⟨true,148618029⟩⟩, ⟨⟨false,16007536⟩,⟨false,16107493⟩⟩,
        ⟨⟨true,1754071⟩,⟨true,1741530⟩⟩, ⟨⟨false,190950⟩,⟨false,192684⟩⟩,
        ⟨⟨true,21413⟩,⟨true,20994⟩⟩, ⟨⟨false,2231⟩,⟨false,2501⟩⟩, ⟨⟨true,410⟩,⟨true,156⟩⟩], [
        ⟨⟨false,13616740393805⟩,⟨false,13630898996090⟩⟩,
        ⟨⟨true,1313643870237⟩,⟨true,1311090591509⟩⟩,
        ⟨⟨false,130862998405⟩,⟨false,131232189191⟩⟩,
        ⟨⟨true,13470941428⟩,⟨true,13421589371⟩⟩, ⟨⟨false,1405256791⟩,⟨false,1411616751⟩⟩,
        ⟨⟨true,150296369⟩,⟨true,149492834⟩⟩, ⟨⟨false,16103502⟩,⟨false,16203931⟩⟩,
        ⟨⟨true,1764734⟩,⟨true,1752132⟩⟩, ⟨⟨false,192132⟩,⟨false,193868⟩⟩,
        ⟨⟨true,21545⟩,⟨true,21123⟩⟩, ⟨⟨false,2245⟩,⟨false,2520⟩⟩, ⟨⟨true,412⟩,⟨true,158⟩⟩,
        ⟨⟨true,65⟩,⟨false,180⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14122404082464⟩,⟨false,14136798374971⟩⟩, [
        ⟨⟨false,14056644378213⟩,⟨false,14071065926080⟩⟩,
        ⟨⟨true,1326897908089⟩,⟨true,1324303887871⟩⟩,
        ⟨⟨false,130955460663⟩,⟨false,131326875511⟩⟩,
        ⟨⟨true,13428336441⟩,⟨true,13378964183⟩⟩, ⟨⟨false,1398520775⟩,⟨false,1404865818⟩⟩,
        ⟨⟨true,149472239⟩,⟨true,148671641⟩⟩, ⟨⟨false,16009739⟩,⟨false,16109766⟩⟩,
        ⟨⟨true,1754189⟩,⟨true,1741598⟩⟩, ⟨⟨false,190934⟩,⟨false,192716⟩⟩,
        ⟨⟨true,21445⟩,⟨true,20978⟩⟩, ⟨⟨false,2215⟩,⟨false,2533⟩⟩, ⟨⟨true,442⟩,⟨true,140⟩⟩], [
        ⟨⟨false,14122404082464⟩,⟨false,14136798374971⟩⟩,
        ⟨⟨true,1333620079964⟩,⟨true,1331022687471⟩⟩,
        ⟨⟨false,131657829426⟩,⟨false,132030220070⟩⟩,
        ⟨⟨true,13503175670⟩,⟨true,13453634368⟩⟩, ⟨⟨false,1406562052⟩,⟨false,1412932296⟩⟩,
        ⟨⟨true,150350589⟩,⟨true,149546491⟩⟩, ⟨⟨false,16105707⟩,⟨false,16206205⟩⟩,
        ⟨⟨true,1764852⟩,⟨true,1752201⟩⟩, ⟨⟨false,192116⟩,⟨false,193900⟩⟩,
        ⟨⟨true,21577⟩,⟨true,21107⟩⟩, ⟨⟨false,2229⟩,⟨false,2552⟩⟩, ⟨⟨true,444⟩,⟨true,142⟩⟩,
        ⟨⟨true,81⟩,⟨false,212⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14426092582666⟩,⟨false,14440583448747⟩⟩, [
        ⟨⟨false,14360238578750⟩,⟨false,14374757057646⟩⟩,
        ⟨⟨true,1334355659896⟩,⟨true,1331739545557⟩⟩,
        ⟨⟨false,131143131796⟩,⟨false,131515623443⟩⟩,
        ⟨⟨true,13433242662⟩,⟨true,13383828432⟩⟩, ⟨⟨false,1398649761⟩,⟨false,1404996334⟩⟩,
        ⟨⟨true,149475798⟩,⟨true,148675110⟩⟩, ⟨⟨false,16009811⟩,⟨false,16109887⟩⟩,
        ⟨⟨true,1754221⟩,⟨true,1741582⟩⟩, ⟨⟨false,190918⟩,⟨false,192748⟩⟩,
        ⟨⟨true,21477⟩,⟨true,20962⟩⟩, ⟨⟨false,2199⟩,⟨false,2565⟩⟩, ⟨⟨true,474⟩,⟨true,124⟩⟩], [
        ⟨⟨false,14426092582666⟩,⟨false,14440583448747⟩⟩,
        ⟨⟨true,1341080273883⟩,⟨true,1338460789130⟩⟩,
        ⟨⟨false,131845565372⟩,⟨false,132219032968⟩⟩,
        ⟨⟨true,13508083650⟩,⟨true,13458500372⟩⟩, ⟨⟨false,1406691085⟩,⟨false,1413062859⟩⟩,
        ⟨⟨true,150354149⟩,⟨true,149549962⟩⟩, ⟨⟨false,16105779⟩,⟨false,16206326⟩⟩,
        ⟨⟨true,1764884⟩,⟨true,1752185⟩⟩, ⟨⟨false,192100⟩,⟨false,193932⟩⟩,
        ⟨⟨true,21609⟩,⟨true,21091⟩⟩, ⟨⟨false,2213⟩,⟨false,2584⟩⟩, ⟨⟨true,476⟩,⟨true,126⟩⟩,
        ⟨⟨true,97⟩,⟨false,244⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14606844918131⟩,⟨false,14621366508223⟩⟩, [
        ⟨⟨false,14540981018606⟩,⟨false,14555530295010⟩⟩,
        ⟨⟨true,1336080851101⟩,⟨true,1333453417413⟩⟩,
        ⟨⟨false,131162727202⟩,⟨false,131535461890⟩⟩,
        ⟨⟨true,13433493760⟩,⟨true,13384074956⟩⟩, ⟨⟨false,1398653021⟩,⟨false,1404999710⟩⟩,
        ⟨⟨true,149475872⟩,⟨true,148675135⟩⟩, ⟨⟨false,16009795⟩,⟨false,16109919⟩⟩,
        ⟨⟨true,1754253⟩,⟨true,1741566⟩⟩, ⟨⟨false,190902⟩,⟨false,192780⟩⟩,
        ⟨⟨true,21509⟩,⟨true,20946⟩⟩, ⟨⟨false,2183⟩,⟨false,2597⟩⟩, ⟨⟨true,506⟩,⟨true,108⟩⟩], [
        ⟨⟨false,14606844918131⟩,⟨false,14621366508223⟩⟩,
        ⟨⟨true,1342805589488⟩,⟨true,1340174785405⟩⟩,
        ⟨⟨false,131865162432⟩,⟨false,132238873075⟩⟩,
        ⟨⟨true,13508334770⟩,⟨true,13458746918⟩⟩, ⟨⟨false,1406694345⟩,⟨false,1413066236⟩⟩,
        ⟨⟨true,150354223⟩,⟨true,149549987⟩⟩, ⟨⟨false,16105763⟩,⟨false,16206358⟩⟩,
        ⟨⟨true,1764916⟩,⟨true,1752169⟩⟩, ⟨⟨false,192084⟩,⟨false,193964⟩⟩,
        ⟨⟨true,21641⟩,⟨true,21075⟩⟩, ⟨⟨false,2197⟩,⟨false,2616⟩⟩, ⟨⟨true,508⟩,⟨true,110⟩⟩,
        ⟨⟨true,113⟩,⟨false,276⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14713455027980⟩,⟨false,14727993739445⟩⟩, [
        ⟨⟨false,14647588450743⟩,⟨false,14662154877923⟩⟩,
        ⟨⟨true,1335488837381⟩,⟨true,1332854935016⟩⟩,
        ⟨⟨false,131168013011⟩,⟨false,131540827874⟩⟩,
        ⟨⟨true,13433440626⟩,⟨true,13384020645⟩⟩, ⟨⟨false,1398653575⟩,⟨false,1405000323⟩⟩,
        ⟨⟨true,149475885⟩,⟨true,148675100⟩⟩, ⟨⟨false,16009779⟩,⟨false,16109951⟩⟩,
        ⟨⟨true,1754270⟩,⟨true,1741535⟩⟩, ⟨⟨false,190886⟩,⟨false,192812⟩⟩,
        ⟨⟨true,21526⟩,⟨true,20915⟩⟩, ⟨⟨false,2167⟩,⟨false,2629⟩⟩, ⟨⟨true,523⟩,⟨true,77⟩⟩], [
        ⟨⟨false,14713455027980⟩,⟨false,14727993739445⟩⟩,
        ⟨⟨true,1342213548783⟩,⟨true,1339576276269⟩⟩,
        ⟨⟨false,131870448531⟩,⟨false,132244239352⟩⟩,
        ⟨⟨true,13508281633⟩,⟨true,13458692604⟩⟩, ⟨⟨false,1406694899⟩,⟨false,1413066849⟩⟩,
        ⟨⟨true,150354236⟩,⟨true,149549952⟩⟩, ⟨⟨false,16105747⟩,⟨false,16206390⟩⟩,
        ⟨⟨true,1764933⟩,⟨true,1752138⟩⟩, ⟨⟨false,192068⟩,⟨false,193996⟩⟩,
        ⟨⟨true,21658⟩,⟨true,21044⟩⟩, ⟨⟨false,2181⟩,⟨false,2648⟩⟩, ⟨⟨true,525⟩,⟨true,79⟩⟩,
        ⟨⟨true,129⟩,⟨false,308⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14775766122063⟩,⟨false,14790324728467⟩⟩, [
        ⟨⟨false,14709885483931⟩,⟨false,14724471881046⟩⟩,
        ⟨⟨true,1334197274279⟩,⟨true,1331559149013⟩⟩,
        ⟨⟨false,131195974156⟩,⟨false,131568952973⟩⟩,
        ⟨⟨true,13432811012⟩,⟨true,13383385560⟩⟩, ⟨⟨false,1398668234⟩,⟨false,1405015187⟩⟩,
        ⟨⟨true,149475558⟩,⟨true,148674716⟩⟩, ⟨⟨false,16009766⟩,⟨false,16109986⟩⟩,
        ⟨⟨true,1754286⟩,⟨true,1741503⟩⟩, ⟨⟨false,190870⟩,⟨false,192844⟩⟩,
        ⟨⟨true,21542⟩,⟨true,20883⟩⟩, ⟨⟨false,2151⟩,⟨false,2661⟩⟩, ⟨⟨true,539⟩,⟨true,45⟩⟩], [
        ⟨⟨false,14775766122063⟩,⟨false,14790324728467⟩⟩,
        ⟨⟨true,1340921669028⟩,⟨true,1338280174487⟩⟩,
        ⟨⟨false,131898417055⟩,⟨false,132272371833⟩⟩,
        ⟨⟨true,13507651842⟩,⟨true,13458057341⟩⟩, ⟨⟨false,1406709563⟩,⟨false,1413081717⟩⟩,
        ⟨⟨true,150353909⟩,⟨true,149549568⟩⟩, ⟨⟨false,16105734⟩,⟨false,16206425⟩⟩,
        ⟨⟨true,1764949⟩,⟨true,1752106⟩⟩, ⟨⟨false,192052⟩,⟨false,194028⟩⟩,
        ⟨⟨true,21674⟩,⟨true,21012⟩⟩, ⟨⟨false,2165⟩,⟨false,2680⟩⟩, ⟨⟨true,541⟩,⟨true,47⟩⟩,
        ⟨⟨true,145⟩,⟨false,340⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14811858904688⟩,⟨false,14826434928960⟩⟩, [
        ⟨⟨false,14745954462574⟩,⟨false,14760558353004⟩⟩,
        ⟨⟨true,1332898979136⟩,⟨true,1330257979105⟩⟩,
        ⟨⟨false,131243395728⟩,⟨false,131616563358⟩⟩,
        ⟨⟨true,13431053725⟩,⟨true,13381618351⟩⟩, ⟨⟨false,1398734240⟩,⟨false,1405081718⟩⟩,
        ⟨⟨true,149473067⟩,⟨true,148672157⟩⟩, ⟨⟨false,16009840⟩,⟨false,16110109⟩⟩,
        ⟨⟨true,1754302⟩,⟨true,1741471⟩⟩, ⟨⟨false,190854⟩,⟨false,192876⟩⟩,
        ⟨⟨true,21558⟩,⟨true,20851⟩⟩, ⟨⟨false,2135⟩,⟨false,2693⟩⟩, ⟨⟨true,555⟩,⟨true,13⟩⟩], [
        ⟨⟨false,14811858904688⟩,⟨false,14826434928960⟩⟩,
        ⟨⟨true,1339622491863⟩,⟨true,1336978123725⟩⟩,
        ⟨⟨false,131945871771⟩,⟨false,132320015368⟩⟩,
        ⟨⟨true,13505893294⟩,⟨true,13456288865⟩⟩, ⟨⟨false,1406775618⟩,⟨false,1413148295⟩⟩,
        ⟨⟨true,150351416⟩,⟨true,149547007⟩⟩, ⟨⟨false,16105808⟩,⟨false,16206548⟩⟩,
        ⟨⟨true,1764965⟩,⟨true,1752074⟩⟩, ⟨⟨false,192036⟩,⟨false,194060⟩⟩,
        ⟨⟨true,21690⟩,⟨true,20980⟩⟩, ⟨⟨false,2149⟩,⟨false,2712⟩⟩, ⟨⟨true,557⟩,⟨true,15⟩⟩,
        ⟨⟨true,161⟩,⟨false,372⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14832577645457⟩,⟨false,14847167147383⟩⟩, [
        ⟨⟨false,14766645643745⟩,⟨false,14781263069963⟩⟩,
        ⟨⟨true,1331836696617⟩,⟨true,1329193694835⟩⟩,
        ⟨⟨false,131298330148⟩,⟨false,131671675819⟩⟩,
        ⟨⟨true,13428192040⟩,⟨true,13378743665⟩⟩, ⟨⟨false,1398884369⟩,⟨false,1405232759⟩⟩,
        ⟨⟨true,149465159⟩,⟨true,148664142⟩⟩, ⟨⟨false,16010238⟩,⟨false,16110557⟩⟩,
        ⟨⟨true,1754304⟩,⟨true,1741425⟩⟩, ⟨⟨false,190838⟩,⟨false,192908⟩⟩,
        ⟨⟨true,21574⟩,⟨true,20819⟩⟩, ⟨⟨false,2119⟩,⟨false,2725⟩⟩, ⟨⟨true,571⟩,⟨false,19⟩⟩], [
        ⟨⟨false,14832577645457⟩,⟨false,14847167147383⟩⟩,
        ⟨⟨true,1338558773740⟩,⟨true,1335912404887⟩⟩,
        ⟨⟨false,132000881516⟩,⟨false,132375203196⟩⟩,
        ⟨⟨true,13503027629⟩,⟨true,13453410193⟩⟩, ⟨⟨false,1406925961⟩,⟨false,1413299547⟩⟩,
        ⟨⟨true,150343494⟩,⟨true,149538982⟩⟩, ⟨⟨false,16106207⟩,⟨false,16206997⟩⟩,
        ⟨⟨true,1764967⟩,⟨true,1752028⟩⟩, ⟨⟨false,192020⟩,⟨false,194092⟩⟩,
        ⟨⟨true,21706⟩,⟨true,20948⟩⟩, ⟨⟨false,2133⟩,⟨false,2744⟩⟩, ⟨⟨true,573⟩,⟨false,17⟩⟩,
        ⟨⟨true,177⟩,⟨false,404⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14844364402928⟩,⟨false,14858963605895⟩⟩, [
        ⟨⟨false,14778405988403⟩,⟨false,14793033153570⟩⟩,
        ⟨⟨true,1331051507350⟩,⟨true,1328407079694⟩⟩,
        ⟨⟨false,131350981348⟩,⟨false,131724479797⟩⟩,
        ⟨⟨true,13424646013⟩,⟨true,13375183479⟩⟩, ⟨⟨false,1399124222⟩,⟨false,1405473853⟩⟩,
        ⟨⟨true,149448884⟩,⟨true,148647725⟩⟩, ⟨⟨false,16011325⟩,⟨false,16111701⟩⟩,
        ⟨⟨true,1754252⟩,⟨true,1741325⟩⟩, ⟨⟨false,190822⟩,⟨false,192940⟩⟩,
        ⟨⟨true,21590⟩,⟨true,20787⟩⟩, ⟨⟨false,2103⟩,⟨false,2757⟩⟩, ⟨⟨true,587⟩,⟨false,51⟩⟩], [
        ⟨⟨false,14844364402928⟩,⟨false,14858963605895⟩⟩,
        ⟨⟨true,1337771805539⟩,⟨true,1335124011493⟩⟩,
        ⟨⟨false,132053653049⟩,⟨false,132428127598⟩⟩,
        ⟨⟨true,13499473427⟩,⟨true,13449841817⟩⟩, ⟨⟨false,1407166373⟩,⟨false,1413541203⟩⟩,
        ⟨⟨true,150327183⟩,⟨true,149522525⟩⟩, ⟨⟨false,16107301⟩,⟨false,16208142⟩⟩,
        ⟨⟨true,1764915⟩,⟨true,1751928⟩⟩, ⟨⟨false,192004⟩,⟨false,194124⟩⟩,
        ⟨⟨true,21722⟩,⟨true,20916⟩⟩, ⟨⟨false,2117⟩,⟨false,2776⟩⟩, ⟨⟨true,589⟩,⟨false,49⟩⟩,
        ⟨⟨true,193⟩,⟨false,436⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14851009683724⟩,⟨false,14865615533360⟩⟩, [
        ⟨⟨false,14785028710396⟩,⟨false,14799662543377⟩⟩,
        ⟨⟨true,1330506640454⟩,⟨true,1327861202062⟩⟩,
        ⟨⟨false,131395938575⟩,⟨false,131769560662⟩⟩,
        ⟨⟨true,13420925823⟩,⟨true,13371449529⟩⟩, ⟨⟨false,1399432956⟩,⟨false,1405784040⟩⟩,
        ⟨⟨true,149423210⟩,⟨true,148621861⟩⟩, ⟨⟨false,16013445⟩,⟨false,16113884⟩⟩,
        ⟨⟨true,1754097⟩,⟨true,1741120⟩⟩, ⟨⟨false,190813⟩,⟨false,192979⟩⟩,
        ⟨⟨true,21606⟩,⟨true,20755⟩⟩, ⟨⟨false,2087⟩,⟨false,2789⟩⟩, ⟨⟨true,603⟩,⟨false,83⟩⟩], [
        ⟨⟨false,14851009683724⟩,⟨false,14865615533360⟩⟩,
        ⟨⟨true,1337225071839⟩,⟨true,1334576267151⟩⟩,
        ⟨⟨false,132098765206⟩,⟨false,132473363533⟩⟩,
        ⟨⟨true,13495740338⟩,⟨true,13446094949⟩⟩, ⟨⟨false,1407476185⟩,⟨false,1413852470⟩⟩,
        ⟨⟨true,150301417⟩,⟨true,149496570⟩⟩, ⟨⟨false,16109430⟩,⟨false,16210333⟩⟩,
        ⟨⟨true,1764760⟩,⟨true,1751723⟩⟩, ⟨⟨false,191995⟩,⟨false,194163⟩⟩,
        ⟨⟨true,21738⟩,⟨true,20884⟩⟩, ⟨⟨false,2101⟩,⟨false,2808⟩⟩, ⟨⟨true,605⟩,⟨false,81⟩⟩,
        ⟨⟨true,209⟩,⟨false,468⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14854722644170⟩,⟨false,14869332882526⟩⟩, [
        ⟨⟨false,14788723869112⟩,⟨false,14803362100395⟩⟩,
        ⟨⟨true,1330145036099⟩,⟨true,1327498894209⟩⟩,
        ⟨⟨false,131431398189⟩,⟨false,131805116664⟩⟩,
        ⟨⟨true,13417441440⟩,⟨true,13367952744⟩⟩, ⟨⟨false,1399776048⟩,⟨false,1406128665⟩⟩,
        ⟨⟨true,149389377⟩,⟨true,148587806⟩⟩, ⟨⟨false,16016769⟩,⟨false,16117276⟩⟩,
        ⟨⟨true,1753790⟩,⟨true,1740762⟩⟩, ⟨⟨false,190821⟩,⟨false,193036⟩⟩,
        ⟨⟨true,21622⟩,⟨true,20723⟩⟩, ⟨⟨false,2071⟩,⟨false,2821⟩⟩, ⟨⟨true,619⟩,⟨false,115⟩⟩], [
        ⟨⟨false,14854722644170⟩,⟨false,14869332882526⟩⟩,
        ⟨⟨true,1336861718164⟩,⟨true,1334212209540⟩⟩,
        ⟨⟨false,132134397078⟩,⟨false,132509091971⟩⟩,
        ⟨⟨true,13492238956⟩,⟨true,13442581135⟩⟩, ⟨⟨false,1407820956⟩,⟨false,1414198778⟩⟩,
        ⟨⟨true,150267419⟩,⟨true,149462349⟩⟩, ⟨⟨false,16112771⟩,⟨false,16213742⟩⟩,
        ⟨⟨true,1764450⟩,⟨true,1751363⟩⟩, ⟨⟨false,192004⟩,⟨false,194220⟩⟩,
        ⟨⟨true,21754⟩,⟨true,20852⟩⟩, ⟨⟨false,2085⟩,⟨false,2840⟩⟩, ⟨⟨true,621⟩,⟨false,113⟩⟩,
        ⟨⟨true,225⟩,⟨false,500⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14856778607214⟩,⟨false,14871391658994⟩⟩, [
        ⟨⟨false,14790766586000⟩,⟨false,14805407633286⟩⟩,
        ⟨⟨true,1329913137004⟩,⟨true,1327266515732⟩⟩,
        ⟨⟨false,131457765454⟩,⟨false,131831556946⟩⟩,
        ⟨⟨true,13414438803⟩,⟨true,13364939562⟩⟩, ⟨⟨false,1400118501⟩,⟨false,1406472610⟩⟩,
        ⟨⟨true,149350277⟩,⟨true,148548465⟩⟩, ⟨⟨false,16021222⟩,⟨false,16121802⟩⟩,
        ⟨⟨true,1753301⟩,⟨true,1740222⟩⟩, ⟨⟨false,190856⟩,⟨false,193119⟩⟩,
        ⟨⟨true,21638⟩,⟨true,20691⟩⟩, ⟨⟨false,2055⟩,⟨false,2853⟩⟩, ⟨⟨true,635⟩,⟨false,147⟩⟩], [
        ⟨⟨false,14856778607214⟩,⟨false,14871391658994⟩⟩,
        ⟨⟨true,1336628310595⟩,⟨true,1333978321807⟩⟩,
        ⟨⟨false,132160936397⟩,⟨false,132535704521⟩⟩,
        ⟨⟨true,13489216664⟩,⟨true,13439548258⟩⟩, ⟨⟨false,1408165657⟩,⟨false,1414544978⟩⟩,
        ⟨⟨true,150228062⟩,⟨true,149422751⟩⟩, ⟨⟨false,16117255⟩,⟨false,16218297⟩⟩,
        ⟨⟨true,1763958⟩,⟨true,1750819⟩⟩, ⟨⟨false,192039⟩,⟨false,194304⟩⟩,
        ⟨⟨true,21770⟩,⟨true,20820⟩⟩, ⟨⟨false,2069⟩,⟨false,2872⟩⟩, ⟨⟨true,637⟩,⟨false,145⟩⟩,
        ⟨⟨true,241⟩,⟨false,532⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,716645971676⟩,⟨true,706828903570⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,716645971676⟩,⟨true,706828903570⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z19B1
