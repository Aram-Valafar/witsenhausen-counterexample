import Discharge.CalEarly.P3Z64D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z64B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z64D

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

private def midA : Iv := ⟨⟨false,22595205920746⟩,⟨false,22597243333772⟩⟩
private def halfA : Iv := ⟨⟨false,4012312165850⟩,⟨false,4012375288727⟩⟩
private def midB : Iv := ⟨⟨false,30689786657506⟩,⟨false,30690836925458⟩⟩
private def halfB : Iv := ⟨⟨false,4081218302958⟩,⟨false,4082268570910⟩⟩
private def midDiff : Iv := ⟨⟨true,8094580736764⟩,⟨true,8093593591684⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4138386591242⟩,⟨true,4138332929910⟩⟩,
    ⟨⟨false,132007335329⟩,⟨false,132008255971⟩⟩, ⟨⟨false,1175750555⟩,⟨false,1175841347⟩⟩,
    ⟨⟨true,13618115⟩,⟨true,13617992⟩⟩, ⟨⟨true,1043998⟩,⟨true,1043906⟩⟩,
    ⟨⟨false,10926⟩,⟨false,10930⟩⟩, ⟨⟨false,1354⟩,⟨false,1357⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4138333502712⟩,⟨false,4138386054322⟩⟩,
    ⟨⟨false,129658977411⟩,⟨false,129694966643⟩⟩, ⟨⟨false,1415821716⟩,⟨false,1416488557⟩⟩,
    ⟨⟨true,11690031⟩,⟨true,11677700⟩⟩, ⟨⟨true,1233196⟩,⟨true,1231955⟩⟩,
    ⟨⟨false,4673⟩,⟨false,4695⟩⟩, ⟨⟨false,1832⟩,⟨false,1840⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1817039120907⟩,⟨false,1817635759375⟩⟩, [
        ⟨⟨false,1805640184952⟩,⟨false,1806242427732⟩⟩,
        ⟨⟨true,202503818807⟩,⟨true,202341204070⟩⟩,
        ⟨⟨false,22705689076⟩,⟨false,22734842792⟩⟩, ⟨⟨true,2555920585⟩,⟨true,2551392902⟩⟩,
        ⟨⟨false,287082309⟩,⟨false,287735610⟩⟩, ⟨⟨true,32435769⟩,⟨true,32345590⟩⟩,
        ⟨⟨false,3649170⟩,⟨false,3661281⟩⟩, ⟨⟨true,413830⟩,⟨true,412215⟩⟩,
        ⟨⟨false,46612⟩,⟨false,46849⟩⟩, ⟨⟨true,5332⟩,⟨true,5259⟩⟩,
        ⟨⟨false,575⟩,⟨false,625⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1817039120907⟩,⟨false,1817635759375⟩⟩,
        ⟨⟨true,203784703751⟩,⟨true,203622089922⟩⟩,
        ⟨⟨false,22849815303⟩,⟨false,22879041130⟩⟩, ⟨⟨true,2572175863⟩,⟨true,2567631750⟩⟩,
        ⟨⟨false,288914369⟩,⟨false,289570485⟩⟩, ⟨⟨true,32643157⟩,⟨true,32552549⟩⟩,
        ⟨⟨false,3672582⟩,⟨false,3684750⟩⟩, ⟨⟨true,416492⟩,⟨true,414866⟩⟩,
        ⟨⟨false,46911⟩,⟨false,47151⟩⟩, ⟨⟨true,5365⟩,⟨true,5293⟩⟩,
        ⟨⟨false,577⟩,⟨false,630⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3141134464567⟩,⟨false,3142115618743⟩⟩, [
        ⟨⟨false,3123433526603⟩,⟨false,3124424351048⟩⟩,
        ⟨⟨true,331150945701⟩,⟨true,330881062759⟩⟩,
        ⟨⟨false,35266677878⟩,⟨false,35313259567⟩⟩, ⟨⟨true,3788017322⟩,⟨true,3781086958⟩⟩,
        ⟨⟨false,407682404⟩,⟨false,408641317⟩⟩, ⟨⟨true,44321365⟩,⟨true,44194105⟩⟩,
        ⟨⟨false,4815247⟩,⟨false,4831751⟩⟩, ⟨⟨true,529307⟩,⟨true,527155⟩⟩,
        ⟨⟨false,57945⟩,⟨false,58280⟩⟩, ⟨⟨true,6485⟩,⟨true,6358⟩⟩,
        ⟨⟨false,664⟩,⟨false,762⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3141134464567⟩,⟨false,3142115618743⟩⟩,
        ⟨⟨true,333048739848⟩,⟨true,332778905893⟩⟩,
        ⟨⟨false,35471311584⟩,⟨false,35517995790⟩⟩, ⟨⟨true,3810223807⟩,⟨true,3803270490⟩⟩,
        ⟨⟨false,410099528⟩,⟨false,411062251⟩⟩, ⟨⟨true,44586569⟩,⟨true,44458738⟩⟩,
        ⟨⟨false,4844357⟩,⟨false,4860929⟩⟩, ⟨⟨true,532536⟩,⟨true,530372⟩⟩,
        ⟨⟨false,58299⟩,⟨false,58635⟩⟩, ⟨⟨true,6523⟩,⟨true,6397⟩⟩,
        ⟨⟨false,666⟩,⟨false,767⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4098024664870⟩,⟨false,4099247421462⟩⟩, [
        ⟨⟨false,4077024737242⟩,⟨false,4078259932437⟩⟩,
        ⟨⟨true,410324666028⟩,⟨true,409984344680⟩⟩,
        ⟨⟨false,41845323967⟩,⟨false,41902054799⟩⟩, ⟨⟨true,4337727027⟩,⟨true,4329582666⟩⟩,
        ⟨⟨false,453526820⟩,⟨false,454618815⟩⟩, ⟨⟨true,48176344⟩,⟨true,48035193⟩⟩,
        ⟨⟨false,5137824⟩,⟨false,5155762⟩⟩, ⟨⟨true,556616⟩,⟨true,554293⟩⟩,
        ⟨⟨false,60212⟩,⟨false,60607⟩⟩, ⟨⟨true,6705⟩,⟨true,6527⟩⟩,
        ⟨⟨false,656⟩,⟨false,803⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4098024664870⟩,⟨false,4099247421462⟩⟩,
        ⟨⟨true,412497470054⟩,⟨true,412157243520⟩⟩,
        ⟨⟨false,42072947576⟩,⟨false,42129792956⟩⟩, ⟨⟨true,4361862120⟩,⟨true,4353692436⟩⟩,
        ⟨⟨false,456105717⟩,⟨false,457201844⟩⟩, ⟨⟨true,48455208⟩,⟨true,48313439⟩⟩,
        ⟨⟨false,5168083⟩,⟨false,5186095⟩⟩, ⟨⟨true,559945⟩,⟨true,557609⟩⟩,
        ⟨⟨false,60573⟩,⟨false,60974⟩⟩, ⟨⟨true,6744⟩,⟨true,6567⟩⟩,
        ⟨⟨false,658⟩,⟨false,808⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4783817309538⟩,⟨false,4785187252509⟩⟩, [
        ⟨⟨false,4761211498521⟩,⟨false,4762595646124⟩⟩,
        ⟨⟨true,457097244082⟩,⟨true,456710746364⟩⟩,
        ⟨⟨false,45048651383⟩,⟨false,45111098924⟩⟩, ⟨⟨true,4558726637⟩,⟨true,4550007581⟩⟩,
        ⟨⟨false,468749905⟩,⟨false,469894544⟩⟩, ⟨⟨true,49236012⟩,⟨true,49090258⟩⟩,
        ⟨⟨false,5211185⟩,⟨false,5229540⟩⟩, ⟨⟨true,561790⟩,⟨true,559392⟩⟩,
        ⟨⟨false,60545⟩,⟨false,60993⟩⟩, ⟨⟨true,6754⟩,⟨true,6528⟩⟩,
        ⟨⟨false,640⟩,⟨false,835⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4783817309538⟩,⟨false,4785187252509⟩⟩,
        ⟨⟨true,459380521381⟩,⟨true,458994148605⟩⟩,
        ⟨⟨false,45283906681⟩,⟨false,45346473190⟩⟩, ⟨⟨true,4583391439⟩,⟨true,4574646289⟩⟩,
        ⟨⟨false,471365589⟩,⟨false,472514444⟩⟩, ⟨⟨true,49517450⟩,⟨true,49371072⟩⟩,
        ⟨⟨false,5241625⟩,⟨false,5260053⟩⟩, ⟨⟨true,565131⟩,⟨true,562721⟩⟩,
        ⟨⟨false,60908⟩,⟨false,61361⟩⟩, ⟨⟨true,6793⟩,⟨true,6568⟩⟩,
        ⟨⟨false,642⟩,⟨false,840⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5271246355790⟩,⟨false,5272702478367⟩⟩, [
        ⟨⟨false,5247936051404⟩,⟨false,5249407419935⟩⟩,
        ⟨⟨true,483200122167⟩,⟨true,482783332974⟩⟩,
        ⟨⟨false,46454020140⟩,⟨false,46519537224⟩⟩, ⟨⟨true,4635186470⟩,⟨true,4626219972⟩⟩,
        ⟨⟨false,472907066⟩,⟨false,474069815⟩⟩, ⟨⟨true,49465317⟩,⟨true,49318278⟩⟩,
        ⟨⟨false,5223742⟩,⟨false,5242217⟩⟩, ⟨⟨true,562516⟩,⟨true,560065⟩⟩,
        ⟨⟨false,60560⟩,⟨false,61056⟩⟩, ⟨⟨true,6786⟩,⟨true,6512⟩⟩,
        ⟨⟨false,624⟩,⟨false,867⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5271246355790⟩,⟨false,5272702478367⟩⟩,
        ⟨⟨true,485521588363⟩,⟨true,485104939550⟩⟩,
        ⟨⟨false,46691359384⟩,⟨false,46756996909⟩⟩, ⟨⟨true,4659965799⟩,⟨true,4650972988⟩⟩,
        ⟨⟨false,475529051⟩,⟨false,476696038⟩⟩, ⟨⟨true,49747108⟩,⟨true,49599441⟩⟩,
        ⟨⟨false,5254203⟩,⟨false,5272749⟩⟩, ⟨⟨true,565858⟩,⟨true,563395⟩⟩,
        ⟨⟨false,60923⟩,⟨false,61424⟩⟩, ⟨⟨true,6825⟩,⟨true,6552⟩⟩,
        ⟨⟨false,626⟩,⟨false,872⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5614818427948⟩,⟨false,5616322318536⟩⟩, [
        ⟨⟨false,5591246222519⟩,⟨false,5592765908893⟩⟩,
        ⟨⟨true,496530659360⟩,⟨true,496093923196⟩⟩,
        ⟨⟨false,46976300444⟩,⟨false,47043344492⟩⟩, ⟨⟨true,4656005786⟩,⟨true,4646947730⟩⟩,
        ⟨⟨false,473738518⟩,⟨false,474906264⟩⟩, ⟨⟨true,49499276⟩,⟨true,49351948⟩⟩,
        ⟨⟨false,5225095⟩,⟨false,5243632⟩⟩, ⟨⟨true,562597⟩,⟨true,560097⟩⟩,
        ⟨⟨false,60544⟩,⟨false,61088⟩⟩, ⟨⟨true,6818⟩,⟨true,6496⟩⟩,
        ⟨⟨false,608⟩,⟨false,899⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5614818427948⟩,⟨false,5616322318536⟩⟩,
        ⟨⟨true,498862513564⟩,⟨true,498425923721⟩⟩,
        ⟨⟨false,47214056626⟩,⟨false,47281221537⟩⟩, ⟨⟨true,4680802052⟩,⟨true,4671717635⟩⟩,
        ⟨⟨false,476361193⟩,⟨false,477533181⟩⟩, ⟨⟨true,49781094⟩,⟨true,49633139⟩⟩,
        ⟨⟨false,5255560⟩,⟨false,5274165⟩⟩, ⟨⟨true,565939⟩,⟨true,563427⟩⟩,
        ⟨⟨false,60907⟩,⟨false,61456⟩⟩, ⟨⟨true,6857⟩,⟨true,6536⟩⟩,
        ⟨⟨false,610⟩,⟨false,904⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5854984783677⟩,⟨false,5856513005409⟩⟩, [
        ⟨⟨false,5831341480241⟩,⟨false,5832885735984⟩⟩,
        ⟨⟨true,502283824517⟩,⟨true,501833859995⟩⟩,
        ⟨⟨false,47117906982⟩,⟨false,47185606639⟩⟩, ⟨⟨true,4659623705⟩,⟨true,4650540196⟩⟩,
        ⟨⟨false,473831869⟩,⟨false,475000554⟩⟩, ⟨⟨true,49501805⟩,⟨true,49354405⟩⟩,
        ⟨⟨false,5225138⟩,⟨false,5243723⟩⟩, ⟨⟨true,562629⟩,⟨true,560081⟩⟩,
        ⟨⟨false,60528⟩,⟨false,61120⟩⟩, ⟨⟨true,6850⟩,⟨true,6480⟩⟩,
        ⟨⟨false,592⟩,⟨false,931⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5854984783677⟩,⟨false,5856513005409⟩⟩,
        ⟨⟨true,504617480946⟩,⟨true,504167664093⟩⟩,
        ⟨⟨false,47355710035⟩,⟨false,47423530651⟩⟩, ⟨⟨true,4684421223⟩,⟨true,4675311345⟩⟩,
        ⟨⟨false,476454580⟩,⟨false,477627503⟩⟩, ⟨⟨true,49783623⟩,⟨true,49635597⟩⟩,
        ⟨⟨false,5255603⟩,⟨false,5274256⟩⟩, ⟨⟨true,565971⟩,⟨true,563411⟩⟩,
        ⟨⟨false,60891⟩,⟨false,61488⟩⟩, ⟨⟨true,6889⟩,⟨true,6520⟩⟩,
        ⟨⟨false,594⟩,⟨false,936⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6021477157945⟩,⟨false,6023015973991⟩⟩, [
        ⟨⟨false,5997825542738⟩,⟨false,5999380448762⟩⟩,
        ⟨⟨true,503786829131⟩,⟨true,503328003629⟩⟩,
        ⟨⟨false,47134381880⟩,⟨false,47202265626⟩⟩, ⟨⟨true,4659828199⟩,⟨true,4650741312⟩⟩,
        ⟨⟨false,473834453⟩,⟨false,475003233⟩⟩, ⟨⟨true,49501868⟩,⟨true,49354419⟩⟩,
        ⟨⟨false,5225122⟩,⟨false,5243755⟩⟩, ⟨⟨true,562661⟩,⟨true,560065⟩⟩,
        ⟨⟨false,60512⟩,⟨false,61152⟩⟩, ⟨⟨true,6882⟩,⟨true,6464⟩⟩,
        ⟨⟨false,576⟩,⟨false,963⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6021477157945⟩,⟨false,6023015973991⟩⟩,
        ⟨⟨true,506120586970⟩,⟨true,505661909128⟩⟩,
        ⟨⟨false,47372186243⟩,⟨false,47440190956⟩⟩, ⟨⟨true,4684625735⟩,⟨true,4675512479⟩⟩,
        ⟨⟨false,476457164⟩,⟨false,477630182⟩⟩, ⟨⟨true,49783686⟩,⟨true,49635611⟩⟩,
        ⟨⟨false,5255587⟩,⟨false,5274288⟩⟩, ⟨⟨true,566003⟩,⟨true,563395⟩⟩,
        ⟨⟨false,60875⟩,⟨false,61520⟩⟩, ⟨⟨true,6921⟩,⟨true,6504⟩⟩,
        ⟨⟨false,578⟩,⟨false,968⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6135937831529⟩,⟨false,6137483889049⟩⟩, [
        ⟨⟨false,6112283075457⟩,⟨false,6113845251414⟩⟩,
        ⟨⟨true,503103246614⟩,⟨true,502638400847⟩⟩,
        ⟨⟨false,47140594395⟩,⟨false,47208559326⟩⟩, ⟨⟨true,4659764469⟩,⟨true,4650676346⟩⟩,
        ⟨⟨false,473835136⟩,⟨false,475003976⟩⟩, ⟨⟨true,49501881⟩,⟨true,49354384⟩⟩,
        ⟨⟨false,5225106⟩,⟨false,5243787⟩⟩, ⟨⟨true,562678⟩,⟨true,560034⟩⟩,
        ⟨⟨false,60496⟩,⟨false,61184⟩⟩, ⟨⟨true,6899⟩,⟨true,6433⟩⟩,
        ⟨⟨false,560⟩,⟨false,995⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6135937831529⟩,⟨false,6137483889049⟩⟩,
        ⟨⟨true,505436972133⟩,⟨true,504972274319⟩⟩,
        ⟨⟨false,47378399115⟩,⟨false,47446485013⟩⟩, ⟨⟨true,4684562000⟩,⟨true,4675447509⟩⟩,
        ⟨⟨false,476457847⟩,⟨false,477630925⟩⟩, ⟨⟨true,49783699⟩,⟨true,49635576⟩⟩,
        ⟨⟨false,5255571⟩,⟨false,5274320⟩⟩, ⟨⟨true,566020⟩,⟨true,563364⟩⟩,
        ⟨⟨false,60859⟩,⟨false,61552⟩⟩, ⟨⟨true,6938⟩,⟨true,6473⟩⟩,
        ⟨⟨false,562⟩,⟨false,1000⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6213974174766⟩,⟨false,6215528450975⟩⟩, [
        ⟨⟨false,6190301332746⟩,⟨false,6191871806869⟩⟩,
        ⟨⟨true,501461807636⟩,⟨true,500992807543⟩⟩,
        ⟨⟨false,47176598944⟩,⟨false,47244729924⟩⟩, ⟨⟨true,4658944508⟩,⟨true,4649850580⟩⟩,
        ⟨⟨false,473854421⟩,⟨false,475023473⟩⟩, ⟨⟨true,49501437⟩,⟨true,49353889⟩⟩,
        ⟨⟨false,5225096⟩,⟨false,5243825⟩⟩, ⟨⟨true,562694⟩,⟨true,560002⟩⟩,
        ⟨⟨false,60480⟩,⟨false,61216⟩⟩, ⟨⟨true,6915⟩,⟨true,6401⟩⟩,
        ⟨⟨false,544⟩,⟨false,1027⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6213974174766⟩,⟨false,6215528450975⟩⟩,
        ⟨⟨true,503795121137⟩,⟨true,503326270058⟩⟩,
        ⟨⟨false,47414413362⟩,⟨false,47482665306⟩⟩, ⟨⟨true,4683741804⟩,⟨true,4674621507⟩⟩,
        ⟨⟨false,476477138⟩,⟨false,477650427⟩⟩, ⟨⟨true,49783255⟩,⟨true,49635081⟩⟩,
        ⟨⟨false,5255561⟩,⟨false,5274358⟩⟩, ⟨⟨true,566036⟩,⟨true,563332⟩⟩,
        ⟨⟨false,60843⟩,⟨false,61584⟩⟩, ⟨⟨true,6954⟩,⟨true,6441⟩⟩,
        ⟨⟨false,546⟩,⟨false,1032⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6266736670287⟩,⟨false,6268298738548⟩⟩, [
        ⟨⟨false,6243028724972⟩,⟨false,6244607083480⟩⟩,
        ⟨⟨true,499554546876⟩,⟨true,499082643195⟩⟩,
        ⟨⟨false,47246589053⟩,⟨false,47314919085⟩⟩, ⟨⟨true,4656339904⟩,⟨true,4647235109⟩⟩,
        ⟨⟨false,473952633⟩,⟨false,475122273⟩⟩, ⟨⟨true,49497709⟩,⟨true,49350088⟩⟩,
        ⟨⟨false,5225217⟩,⟨false,5243994⟩⟩, ⟨⟨true,562710⟩,⟨true,559970⟩⟩,
        ⟨⟨false,60464⟩,⟨false,61248⟩⟩, ⟨⟨true,6931⟩,⟨true,6369⟩⟩,
        ⟨⟨false,528⟩,⟨false,1059⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6266736670287⟩,⟨false,6268298738548⟩⟩,
        ⟨⟨true,501886554046⟩,⟨true,501414801068⟩⟩,
        ⟨⟨false,47484452744⟩,⟨false,47552903736⟩⟩, ⟨⟨true,4681135316⟩,⟨true,4672004153⟩⟩,
        ⟨⟨false,476575420⟩,⟨false,477749305⟩⟩, ⟨⟨true,49779524⟩,⟨true,49631277⟩⟩,
        ⟨⟨false,5255682⟩,⟨false,5274527⟩⟩, ⟨⟨true,566052⟩,⟨true,563300⟩⟩,
        ⟨⟨false,60827⟩,⟨false,61616⟩⟩, ⟨⟨true,6970⟩,⟨true,6409⟩⟩,
        ⟨⟨false,530⟩,⟨false,1064⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6302115344221⟩,⟨false,6303684146982⟩⟩, [
        ⟨⟨false,6278360319252⟩,⟨false,6279945497469⟩⟩,
        ⟨⟨true,497739544422⟩,⟨true,497265588841⟩⟩,
        ⟨⟨false,47340500143⟩,⟨false,47409027480⟩⟩, ⟨⟨true,4651445812⟩,⟨true,4642326262⟩⟩,
        ⟨⟨false,474209460⟩,⟨false,475380149⟩⟩, ⟨⟨true,49484159⟩,⟨true,49336425⟩⟩,
        ⟨⟨false,5225914⟩,⟨false,5244743⟩⟩, ⟨⟨true,562695⟩,⟨true,559907⟩⟩,
        ⟨⟨false,60448⟩,⟨false,61280⟩⟩, ⟨⟨true,6947⟩,⟨true,6337⟩⟩,
        ⟨⟨false,512⟩,⟨false,1091⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6302115344221⟩,⟨false,6303684146982⟩⟩,
        ⟨⟨true,500069098180⟩,⟨true,499595295260⟩⟩,
        ⟨⟨false,47578492597⟩,⟨false,47647140902⟩⟩, ⟨⟨true,4676234422⟩,⟨true,4667088496⟩⟩,
        ⟨⟨false,476832608⟩,⟨false,478007545⟩⟩, ⟨⟨true,49765958⟩,⟨true,49617595⟩⟩,
        ⟨⟨false,5256380⟩,⟨false,5275276⟩⟩, ⟨⟨true,566037⟩,⟨true,563237⟩⟩,
        ⟨⟨false,60811⟩,⟨false,61648⟩⟩, ⟨⟨true,6986⟩,⟨true,6377⟩⟩,
        ⟨⟨false,514⟩,⟨false,1096⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6325641207910⟩,⟨false,6327215500157⟩⟩, [
        ⟨⟨false,6301833708256⟩,⟨false,6303424445640⟩⟩,
        ⟨⟨true,496175425451⟩,⟨true,495700007754⟩⟩,
        ⟨⟨false,47445171903⟩,⟨false,47513877139⟩⟩, ⟨⟨true,4644410709⟩,⟨true,4635274060⟩⟩,
        ⟨⟨false,474684311⟩,⟨false,475856529⟩⟩, ⟨⟨true,49451996⟩,⟨true,49304090⟩⟩,
        ⟨⟨false,5228081⟩,⟨false,5246969⟩⟩, ⟨⟨true,562568⟩,⟨true,559732⟩⟩,
        ⟨⟨false,60434⟩,⟨false,61314⟩⟩, ⟨⟨true,6963⟩,⟨true,6305⟩⟩,
        ⟨⟨false,496⟩,⟨false,1123⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6325641207910⟩,⟨false,6327215500157⟩⟩,
        ⟨⟨true,498501452425⟩,⟨true,498026189241⟩⟩,
        ⟨⟨false,47683402416⟩,⟨false,47752228661⟩⟩, ⟨⟨true,4669183182⟩,⟨true,4660020145⟩⟩,
        ⟨⟨false,477308556⟩,⟨false,478485020⟩⟩, ⟨⟨true,49733718⟩,⟨true,49585182⟩⟩,
        ⟨⟨false,5258550⟩,⟨false,5277504⟩⟩, ⟨⟨true,565910⟩,⟨true,563062⟩⟩,
        ⟨⟨false,60797⟩,⟨false,61682⟩⟩, ⟨⟨true,7002⟩,⟨true,6345⟩⟩,
        ⟨⟨false,498⟩,⟨false,1128⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6341155694366⟩,⟨false,6342734278427⟩⟩, [
        ⟨⟨false,6317295959150⟩,⟨false,6318891040761⟩⟩,
        ⟨⟨true,494908130362⟩,⟨true,494431655246⟩⟩,
        ⟨⟨false,47549336834⟩,⟨false,47618193844⟩⟩, ⟨⟨true,4635824109⟩,⟨true,4626669724⟩⟩,
        ⟨⟨false,475394159⟩,⟨false,476568285⟩⟩, ⟨⟨true,49393167⟩,⟨true,49245023⟩⟩,
        ⟨⟨false,5232949⟩,⟨false,5251904⟩⟩, ⟨⟨true,562182⟩,⟨true,559297⟩⟩,
        ⟨⟨false,60444⟩,⟨false,61373⟩⟩, ⟨⟨true,6979⟩,⟨true,6273⟩⟩,
        ⟨⟨false,480⟩,⟨false,1155⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6341155694366⟩,⟨false,6342734278427⟩⟩,
        ⟨⟨true,497229851367⟩,⟨true,496753532484⟩⟩,
        ⟨⟨false,47787923319⟩,⟨false,47856901422⟩⟩, ⟨⟨true,4660567067⟩,⟨true,4651386274⟩⟩,
        ⟨⟨false,478020858⟩,⟨false,479199233⟩⟩, ⟨⟨true,49674685⟩,⟨true,49525910⟩⟩,
        ⟨⟨false,5263437⟩,⟨false,5282458⟩⟩, ⟨⟨true,565523⟩,⟨true,562626⟩⟩,
        ⟨⟨false,60807⟩,⟨false,61741⟩⟩, ⟨⟨true,7018⟩,⟨true,6313⟩⟩,
        ⟨⟨false,482⟩,⟨false,1160⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6351302212466⟩,⟨false,6352884045830⟩⟩, [
        ⟨⟨false,6327394363350⟩,⟨false,6328992731070⟩⟩,
        ⟨⟨true,493925050493⟩,⟨true,493447797303⟩⟩,
        ⟨⟨false,47645235229⟩,⟨false,47714217083⟩⟩, ⟨⟨true,4626450045⟩,⟨true,4617278558⟩⟩,
        ⟨⟨false,476312365⟩,⟨false,477488646⟩⟩, ⟨⟨true,49303063⟩,⟨true,49154620⟩⟩,
        ⟨⟨false,5241789⟩,⟨false,5260822⟩⟩, ⟨⟨true,561333⟩,⟨true,558396⟩⟩,
        ⟨⟨false,60506⟩,⟨false,61483⟩⟩, ⟨⟨true,6995⟩,⟨true,6241⟩⟩,
        ⟨⟨false,464⟩,⟨false,1187⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6351302212466⟩,⟨false,6352884045830⟩⟩,
        ⟨⟨true,496242068261⟩,⟨true,495764972568⟩⟩,
        ⟨⟨false,47884282399⟩,⟨false,47953385480⟩⟩, ⟨⟨true,4651147784⟩,⟨true,4641949855⟩⟩,
        ⟨⟨false,478943511⟩,⟨false,480124045⟩⟩, ⟨⟨true,49584145⟩,⟨true,49435065⟩⟩,
        ⟨⟨false,5272324⟩,⟨false,5291419⟩⟩, ⟨⟨true,564669⟩,⟨true,561723⟩⟩,
        ⟨⟨false,60869⟩,⟨false,61852⟩⟩, ⟨⟨true,7034⟩,⟨true,6281⟩⟩,
        ⟨⟨false,466⟩,⟨false,1192⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6357883099944⟩,⟨false,6359467329765⟩⟩, [
        ⟨⟨false,6333933413543⟩,⟨false,6335534201924⟩⟩,
        ⟨⟨true,493187434152⟩,⟨true,492709610936⟩⟩,
        ⟨⟨false,47728567651⟩,⟨false,47797649423⟩⟩, ⟨⟨true,4617021073⟩,⟨true,4607833962⟩⟩,
        ⟨⟨false,477380886⟩,⟨false,478559450⟩⟩, ⟨⟨true,49181803⟩,⟨true,49033008⟩⟩,
        ⟨⟨false,5255551⟩,⟨false,5274673⟩⟩, ⟨⟨true,559789⟩,⟨true,556796⟩⟩,
        ⟨⟨false,60660⟩,⟨false,61687⟩⟩, ⟨⟨true,6999⟩,⟨true,6196⟩⟩,
        ⟨⟨false,448⟩,⟨false,1219⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6357883099944⟩,⟨false,6359467329765⟩⟩,
        ⟨⟨true,495499717960⟩,⟨true,495022052959⟩⟩,
        ⟨⟨false,47968151295⟩,⟨false,48037354470⟩⟩, ⟨⟨true,4641657921⟩,⟨true,4632444323⟩⟩,
        ⟨⟨false,480018955⟩,⟨false,481201781⟩⟩, ⟨⟨true,49462098⟩,⟨true,49312665⟩⟩,
        ⟨⟨false,5286178⟩,⟨false,5305362⟩⟩, ⟨⟨true,563113⟩,⟨true,560115⟩⟩,
        ⟨⟨false,61025⟩,⟨false,62056⟩⟩, ⟨⟨true,7037⟩,⟨true,6236⟩⟩,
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
    ⟨true, ⟨⟨false,5293700599189⟩,⟨false,5300076624408⟩⟩, [
        ⟨⟨false,5261625942065⟩,⟨false,5268006508063⟩⟩,
        ⟨⟨true,580421383248⟩,⟨true,579278911129⟩⟩,
        ⟨⟨false,63861627855⟩,⟨false,64036762206⟩⟩, ⟨⟨true,7074543301⟩,⟨true,7049705050⟩⟩,
        ⟨⟨false,779244834⟩,⟨false,782607330⟩⟩, ⟨⟨true,86687907⟩,⟨true,86246485⟩⟩,
        ⟨⟨false,9557947⟩,⟨false,9614674⟩⟩, ⟨⟨true,1067747⟩,⟨true,1060546⟩⟩,
        ⟨⟨false,117811⟩,⟨false,118739⟩⟩, ⟨⟨true,13237⟩,⟨true,13085⟩⟩,
        ⟨⟨false,1434⟩,⟨false,1498⟩⟩, ⟨⟨true,190⟩,⟨true,135⟩⟩], [
        ⟨⟨false,5293700599189⟩,⟨false,5300076624408⟩⟩,
        ⟨⟨true,583964400046⟩,⟨true,582819670184⟩⟩,
        ⟨⟨false,64253011596⟩,⟨false,64428704603⟩⟩, ⟨⟨true,7117958341⟩,⟨true,7093023587⟩⟩,
        ⟨⟨false,784045494⟩,⟨false,787422583⟩⟩, ⟨⟨true,87222655⟩,⟨true,86779177⟩⟩,
        ⟨⟨false,9617127⟩,⟨false,9674137⟩⟩, ⟨⟨true,1074369⟩,⟨true,1067126⟩⟩,
        ⟨⟨false,118542⟩,⟨false,119477⟩⟩, ⟨⟨true,13318⟩,⟨true,13168⟩⟩,
        ⟨⟨false,1444⟩,⟨false,1510⟩⟩, ⟨⟨true,191⟩,⟨true,136⟩⟩, ⟨⟨true,9⟩,⟨false,45⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8644190986014⟩,⟨false,8654104977295⟩⟩, [
        ⟨⟨false,8596680641935⟩,⟨false,8606605262428⟩⟩,
        ⟨⟨true,900986725961⟩,⟨true,899239574770⟩⟩,
        ⟨⟨false,94613286310⟩,⟨false,94872397732⟩⟩, ⟨⟨true,10045960964⟩,⟨true,10010506116⟩⟩,
        ⟨⟨false,1064811540⟩,⟨false,1069446177⟩⟩, ⟨⟨true,114425164⟩,⟨true,113836437⟩⟩,
        ⟨⟨false,12228023⟩,⟨false,12301435⟩⟩, ⟨⟨true,1328449⟩,⟨true,1319361⟩⟩,
        ⟨⟨false,142923⟩,⟨false,144090⟩⟩, ⟨⟨true,15728⟩,⟨true,15503⟩⟩,
        ⟨⟨false,1647⟩,⟨false,1762⟩⟩, ⟨⟨true,239⟩,⟨true,133⟩⟩], [
        ⟨⟨false,8644190986014⟩,⟨false,8654104977295⟩⟩,
        ⟨⟨true,906016599798⟩,⟨true,904266508782⟩⟩,
        ⟨⟨false,95148011450⟩,⟨false,95407871597⟩⟩, ⟨⟨true,10103255576⟩,⟨true,10067673662⟩⟩,
        ⟨⟨false,1070952482⟩,⟨false,1075605875⟩⟩, ⟨⟨true,115090361⟩,⟨true,114499053⟩⟩,
        ⟨⟨false,12299818⟩,⟨false,12373574⟩⟩, ⟨⟨true,1336302⟩,⟨true,1327168⟩⟩,
        ⟨⟨false,143774⟩,⟨false,144950⟩⟩, ⟨⟨true,15819⟩,⟨true,15600⟩⟩,
        ⟨⟨false,1660⟩,⟨false,1777⟩⟩, ⟨⟨true,240⟩,⟨true,134⟩⟩, ⟨⟨true,25⟩,⟨false,77⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10746610045031⟩,⟨false,10758432034154⟩⟩, [
        ⟨⟨false,10692065061708⟩,⟨false,10703902509640⟩⟩,
        ⟨⟨true,1072492321214⟩,⟨true,1070431279972⟩⟩,
        ⟨⟨false,108634536505⟩,⟨false,108932525334⟩⟩,
        ⟨⟨true,11201476544⟩,⟨true,11161726850⟩⟩, ⟨⟨false,1159561348⟩,⟨false,1164642051⟩⟩,
        ⟨⟨true,122286469⟩,⟨true,121653124⟩⟩, ⟨⟨false,12874358⟩,⟨false,12952148⟩⟩,
        ⟨⟨true,1382448⟩,⟨true,1372910⟩⟩, ⟨⟨false,147348⟩,⟨false,148601⟩⟩,
        ⟨⟨true,16127⟩,⟨true,15849⟩⟩, ⟨⟨false,1652⟩,⟨false,1819⟩⟩, ⟨⟨true,271⟩,⟨true,117⟩⟩], [
        ⟨⟨false,10746610045031⟩,⟨false,10758432034154⟩⟩,
        ⟨⟨true,1078099937437⟩,⟨true,1076035800050⟩⟩,
        ⟨⟨false,109216799497⟩,⟨false,109515596293⟩⟩,
        ⟨⟨true,11262701769⟩,⟨true,11222816217⟩⟩, ⟨⟨false,1166026577⟩,⟨false,1171127099⟩⟩,
        ⟨⟨true,122978658⟩,⟨true,122342616⟩⟩, ⟨⟨false,12948385⟩,⟨false,13026534⟩⟩,
        ⟨⟨true,1390487⟩,⟨true,1380902⟩⟩, ⟨⟨false,148216⟩,⟨false,149477⟩⟩,
        ⟨⟨true,16218⟩,⟨true,15948⟩⟩, ⟨⟨false,1665⟩,⟨false,1834⟩⟩, ⟨⟨true,272⟩,⟨true,118⟩⟩,
        ⟨⟨true,41⟩,⟨false,109⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12054562929439⟩,⟨false,12067377871692⟩⟩, [
        ⟨⟨false,11997035497649⟩,⟨false,12009869024490⟩⟩,
        ⟨⟨true,1160578161749⟩,⟨true,1158356845186⟩⟩,
        ⟨⟨false,114580768044⟩,⟨false,114896052582⟩⟩,
        ⟨⟨true,11606694752⟩,⟨true,11565322136⟩⟩, ⟨⟨false,1187052156⟩,⟨false,1192274753⟩⟩,
        ⟨⟨true,124177350⟩,⟨true,123532084⟩⟩, ⟨⟨false,13003196⟩,⟨false,13081988⟩⟩,
        ⟨⟨true,1391411⟩,⟨true,1381755⟩⟩, ⟨⟨false,147934⟩,⟨false,149242⟩⟩,
        ⟨⟨true,16194⟩,⟨true,15867⟩⟩, ⟨⟨false,1636⟩,⟨false,1851⟩⟩, ⟨⟨true,303⟩,⟨true,101⟩⟩], [
        ⟨⟨false,12054562929439⟩,⟨false,12067377871692⟩⟩,
        ⟨⟨true,1166388223445⟩,⟨true,1164163797477⟩⟩,
        ⟨⟨false,115176819753⟩,⟨false,115492928865⟩⟩,
        ⟨⟨true,11668864667⟩,⟨true,11627353956⟩⟩, ⟨⟨false,1193582014⟩,⟨false,1198824663⟩⟩,
        ⟨⟨true,124874006⟩,⟨true,124226023⟩⟩, ⟨⟨false,13077528⟩,⟨false,13156683⟩⟩,
        ⟨⟨true,1399471⟩,⟨true,1389769⟩⟩, ⟨⟨false,148804⟩,⟨false,150119⟩⟩,
        ⟨⟨true,16285⟩,⟨true,15966⟩⟩, ⟨⟨false,1649⟩,⟨false,1866⟩⟩, ⟨⟨true,304⟩,⟨true,102⟩⟩,
        ⟨⟨true,57⟩,⟨false,141⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12861290352651⟩,⟨false,12874598106388⟩⟩, [
        ⟨⟨false,12802622233908⟩,⟨false,12815950308072⟩⟩,
        ⟨⟨true,1203333191790⟩,⟨true,1201031257644⟩⟩,
        ⟨⟨false,116855114479⟩,⟨false,117177687089⟩⟩,
        ⟨⟨true,11729176927⟩,⟨true,11687248264⟩⟩, ⟨⟨false,1193625563⟩,⟨false,1198887351⟩⟩,
        ⟨⟨true,124536316⟩,⟨true,123888383⟩⟩, ⟨⟨false,13022594⟩,⟨false,13101589⟩⟩,
        ⟨⟨true,1392509⟩,⟨true,1382794⟩⟩, ⟨⟨false,147968⟩,⟨false,149326⟩⟩,
        ⟨⟨true,16226⟩,⟨true,15851⟩⟩, ⟨⟨false,1620⟩,⟨false,1883⟩⟩, ⟨⟨true,335⟩,⟨true,85⟩⟩], [
        ⟨⟨false,12861290352651⟩,⟨false,12874598106388⟩⟩,
        ⟨⟨true,1209204395291⟩,⟨true,1206899361487⟩⟩,
        ⟨⟨false,117454463067⟩,⟨false,117777864352⟩⟩,
        ⟨⟨true,11791526029⟩,⟨true,11749458794⟩⟩, ⟨⟨false,1200165160⟩,⟨false,1205447036⟩⟩,
        ⟨⟨true,125233508⟩,⟨true,124582854⟩⟩, ⟨⟨false,13096955⟩,⟨false,13176316⟩⟩,
        ⟨⟨true,1400570⟩,⟨true,1390810⟩⟩, ⟨⟨false,148839⟩,⟨false,150203⟩⟩,
        ⟨⟨true,16317⟩,⟨true,15950⟩⟩, ⟨⟨false,1633⟩,⟨false,1898⟩⟩, ⟨⟨true,336⟩,⟨true,86⟩⟩,
        ⟨⟨true,73⟩,⟨false,173⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13354604357161⟩,⟨false,13368140347227⟩⟩, [
        ⟨⟨false,13295565639301⟩,⟨false,13309122774067⟩⟩,
        ⟨⟨true,1222345141087⟩,⟨true,1220003001072⟩⟩,
        ⟨⟨false,117593779955⟩,⟨false,117919189910⟩⟩,
        ⟨⟨true,11758417949⟩,⟨true,11716325527⟩⟩, ⟨⟨false,1194781977⟩,⟨false,1200052461⟩⟩,
        ⟨⟨true,124583201⟩,⟨true,123934799⟩⟩, ⟨⟨false,13024451⟩,⟨false,13103512⟩⟩,
        ⟨⟨true,1392610⟩,⟨true,1382847⟩⟩, ⟨⟨false,147952⟩,⟨false,149358⟩⟩,
        ⟨⟨true,16258⟩,⟨true,15835⟩⟩, ⟨⟨false,1604⟩,⟨false,1915⟩⟩, ⟨⟨true,367⟩,⟨true,69⟩⟩], [
        ⟨⟨false,13354604357161⟩,⟨false,13368140347227⟩⟩,
        ⟨⟨true,1228230926973⟩,⟨true,1225885693253⟩⟩,
        ⟨⟨false,118193708727⟩,⟨false,118519948215⟩⟩,
        ⟨⟨true,11820790425⟩,⟨true,11778559352⟩⟩, ⟨⟨false,1201322519⟩,⟨false,1206613094⟩⟩,
        ⟨⟨true,125280433⟩,⟨true,124629310⟩⟩, ⟨⟨false,13098815⟩,⟨false,13178240⟩⟩,
        ⟨⟨true,1400671⟩,⟨true,1390863⟩⟩, ⟨⟨false,148823⟩,⟨false,150235⟩⟩,
        ⟨⟨true,16349⟩,⟨true,15934⟩⟩, ⟨⟨false,1617⟩,⟨false,1930⟩⟩, ⟨⟨true,368⟩,⟨true,70⟩⟩,
        ⟨⟨true,89⟩,⟨false,205⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13653680638564⟩,⟨false,13667310691687⟩⟩, [
        ⟨⟨false,13594553378846⟩,⟨false,13608204887833⟩⟩,
        ⟨⟨true,1229516605632⟩,⟨true,1227154338435⟩⟩,
        ⟨⟨false,117770044480⟩,⟨false,118096412566⟩⟩,
        ⟨⟨true,11762916005⟩,⟨true,11720787053⟩⟩, ⟨⟨false,1194897512⟩,⟨false,1200169301⟩⟩,
        ⟨⟨true,124586315⟩,⟨true,123937829⟩⟩, ⟨⟨false,13024510⟩,⟨false,13103620⟩⟩,
        ⟨⟨true,1392642⟩,⟨true,1382831⟩⟩, ⟨⟨false,147936⟩,⟨false,149390⟩⟩,
        ⟨⟨true,16290⟩,⟨true,15819⟩⟩, ⟨⟨false,1588⟩,⟨false,1947⟩⟩, ⟨⟨true,399⟩,⟨true,53⟩⟩], [
        ⟨⟨false,13653680638564⟩,⟨false,13667310691687⟩⟩,
        ⟨⟨true,1235404631073⟩,⟨true,1233039271595⟩⟩,
        ⟨⟨false,118370031289⟩,⟨false,118697229043⟩⟩,
        ⟨⟨true,11825290018⟩,⟨true,11783022411⟩⟩, ⟨⟨false,1201438097⟩,⟨false,1206729977⟩⟩,
        ⟨⟨true,125283549⟩,⟨true,124632341⟩⟩, ⟨⟨false,13098874⟩,⟨false,13178348⟩⟩,
        ⟨⟨true,1400703⟩,⟨true,1390847⟩⟩, ⟨⟨false,148807⟩,⟨false,150267⟩⟩,
        ⟨⟨true,16381⟩,⟨true,15918⟩⟩, ⟨⟨false,1601⟩,⟨false,1962⟩⟩, ⟨⟨true,400⟩,⟨true,54⟩⟩,
        ⟨⟨true,105⟩,⟨false,237⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13833444505433⟩,⟨false,13847104477549⟩⟩, [
        ⟨⟨false,13774307852688⟩,⟨false,13787989344545⟩⟩,
        ⟨⟨true,1231193060643⟩,⟨true,1228820481601⟩⟩,
        ⟨⟨false,117788656931⟩,⟨false,118115243027⟩⟩,
        ⟨⟨true,11763148844⟩,⟨true,11721015867⟩⟩, ⟨⟨false,1194900464⟩,⟨false,1200172363⟩⟩,
        ⟨⟨true,124586383⟩,⟨true,123937848⟩⟩, ⟨⟨false,13024494⟩,⟨false,13103652⟩⟩,
        ⟨⟨true,1392674⟩,⟨true,1382815⟩⟩, ⟨⟨false,147920⟩,⟨false,149422⟩⟩,
        ⟨⟨true,16322⟩,⟨true,15803⟩⟩, ⟨⟨false,1572⟩,⟨false,1979⟩⟩, ⟨⟨true,431⟩,⟨true,37⟩⟩], [
        ⟨⟨false,13833444505433⟩,⟨false,13847104477549⟩⟩,
        ⟨⟨true,1237081201503⟩,⟨true,1234705530169⟩⟩,
        ⟨⟨false,118388645239⟩,⟨false,118716061012⟩⟩,
        ⟨⟨true,11825522878⟩,⟨true,11783251242⟩⟩, ⟨⟨false,1201441050⟩,⟨false,1206733040⟩⟩,
        ⟨⟨true,125283617⟩,⟨true,124632360⟩⟩, ⟨⟨false,13098858⟩,⟨false,13178380⟩⟩,
        ⟨⟨true,1400735⟩,⟨true,1390831⟩⟩, ⟨⟨false,148791⟩,⟨false,150299⟩⟩,
        ⟨⟨true,16413⟩,⟨true,15902⟩⟩, ⟨⟨false,1585⟩,⟨false,1994⟩⟩, ⟨⟨true,432⟩,⟨true,38⟩⟩,
        ⟨⟨true,121⟩,⟨false,269⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13940560572682⟩,⟨false,13954237373535⟩⟩, [
        ⟨⟨false,13881421365988⟩,⟨false,13895119712451⟩⟩,
        ⟨⟨true,1230613772949⟩,⟨true,1228235248350⟩⟩,
        ⟨⟨false,117793702658⟩,⟨false,118120361146⟩⟩,
        ⟨⟨true,11763099411⟩,⟨true,11720965394⟩⟩, ⟨⟨false,1194900966⟩,⟨false,1200172923⟩⟩,
        ⟨⟨true,124586398⟩,⟨true,123937815⟩⟩, ⟨⟨false,13024478⟩,⟨false,13103684⟩⟩,
        ⟨⟨true,1392691⟩,⟨true,1382784⟩⟩, ⟨⟨false,147904⟩,⟨false,149454⟩⟩,
        ⟨⟨true,16339⟩,⟨true,15772⟩⟩, ⟨⟨false,1556⟩,⟨false,2011⟩⟩, ⟨⟨true,448⟩,⟨true,6⟩⟩], [
        ⟨⟨false,13940560572682⟩,⟨false,13954237373535⟩⟩,
        ⟨⟨true,1236501888716⟩,⟨true,1234120272057⟩⟩,
        ⟨⟨false,118393691227⟩,⟨false,118721179397⟩⟩,
        ⟨⟨true,11825473443⟩,⟨true,11783200766⟩⟩, ⟨⟨false,1201441552⟩,⟨false,1206733600⟩⟩,
        ⟨⟨true,125283632⟩,⟨true,124632327⟩⟩, ⟨⟨false,13098842⟩,⟨false,13178412⟩⟩,
        ⟨⟨true,1400752⟩,⟨true,1390800⟩⟩, ⟨⟨false,148775⟩,⟨false,150331⟩⟩,
        ⟨⟨true,16430⟩,⟨true,15871⟩⟩, ⟨⟨false,1569⟩,⟨false,2026⟩⟩, ⟨⟨true,449⟩,⟨true,7⟩⟩,
        ⟨⟨true,137⟩,⟨false,301⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14003835603620⟩,⟨false,14017532358291⟩⟩, [
        ⟨⟨false,13944682818793⟩,⟨false,13958401186937⟩⟩,
        ⟨⟨true,1229334612066⟩,⟨true,1226952128690⟩⟩,
        ⟨⟨false,117820713039⟩,⟨false,118147520821⟩⟩,
        ⟨⟨true,11762506184⟩,⟨true,11720367288⟩⟩, ⟨⟨false,1194914437⟩,⟨false,1200186577⟩⟩,
        ⟨⟨true,124586106⟩,⟨true,123937473⟩⟩, ⟨⟨false,13024465⟩,⟨false,13103719⟩⟩,
        ⟨⟨true,1392707⟩,⟨true,1382752⟩⟩, ⟨⟨false,147888⟩,⟨false,149486⟩⟩,
        ⟨⟨true,16355⟩,⟨true,15740⟩⟩, ⟨⟨false,1540⟩,⟨false,2043⟩⟩, ⟨⟨true,464⟩,⟨false,26⟩⟩], [
        ⟨⟨false,14003835603620⟩,⟨false,14017532358291⟩⟩,
        ⟨⟨true,1235222429570⟩,⟨true,1232836854916⟩⟩,
        ⟨⟨false,118420708395⟩,⟨false,118748345854⟩⟩,
        ⟨⟨true,11824880057⟩,⟨true,11782602501⟩⟩, ⟨⟨false,1201455026⟩,⟨false,1206747256⟩⟩,
        ⟨⟨true,125283340⟩,⟨true,124631984⟩⟩, ⟨⟨false,13098829⟩,⟨false,13178447⟩⟩,
        ⟨⟨true,1400768⟩,⟨true,1390768⟩⟩, ⟨⟨false,148759⟩,⟨false,150363⟩⟩,
        ⟨⟨true,16446⟩,⟨true,15839⟩⟩, ⟨⟨false,1553⟩,⟨false,2058⟩⟩, ⟨⟨true,465⟩,⟨false,25⟩⟩,
        ⟨⟨true,153⟩,⟨false,333⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14040892671188⟩,⟨false,14054607142790⟩⟩, [
        ⟨⟨false,13981716633860⟩,⟨false,13995452788176⟩⟩,
        ⟨⟨true,1228034270404⟩,⟨true,1225649034282⟩⟩,
        ⟨⟨false,117867045709⟩,⟨false,118194028924⟩⟩,
        ⟨⟨true,11760831306⟩,⟨true,11718683431⟩⟩, ⟨⟨false,1194975806⟩,⟨false,1200248415⟩⟩,
        ⟨⟨true,124583850⟩,⟨true,123935150⟩⟩, ⟨⟨false,13024526⟩,⟨false,13103829⟩⟩,
        ⟨⟨true,1392723⟩,⟨true,1382720⟩⟩, ⟨⟨false,147872⟩,⟨false,149518⟩⟩,
        ⟨⟨true,16371⟩,⟨true,15708⟩⟩, ⟨⟨false,1524⟩,⟨false,2075⟩⟩, ⟨⟨true,480⟩,⟨false,58⟩⟩], [
        ⟨⟨false,14040892671188⟩,⟨false,14054607142790⟩⟩,
        ⟨⟨true,1233921247419⟩,⟨true,1231532921062⟩⟩,
        ⟨⟨false,118467071870⟩,⟨false,118794884775⟩⟩,
        ⟨⟨true,11823204037⟩,⟨true,11780917496⟩⟩, ⟨⟨false,1201516438⟩,⟨false,1206809136⟩⟩,
        ⟨⟨true,125281084⟩,⟨true,124629660⟩⟩, ⟨⟨false,13098890⟩,⟨false,13178558⟩⟩,
        ⟨⟨true,1400784⟩,⟨true,1390736⟩⟩, ⟨⟨false,148743⟩,⟨false,150395⟩⟩,
        ⟨⟨true,16462⟩,⟨true,15807⟩⟩, ⟨⟨false,1537⟩,⟨false,2090⟩⟩, ⟨⟨true,481⟩,⟨false,57⟩⟩,
        ⟨⟨true,169⟩,⟨false,365⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14062409123609⟩,⟨false,14076137480939⟩⟩, [
        ⟨⟨false,14003205851503⟩,⟨false,14016955945448⟩⟩,
        ⟨⟨true,1226958010572⟩,⟨true,1224570818212⟩⟩,
        ⟨⟨false,117921341630⟩,⟨false,118248493555⟩⟩,
        ⟨⟨true,11758072053⟩,⟨true,11715912198⟩⟩, ⟨⟨false,1195117021⟩,⟨false,1200390451⟩⟩,
        ⟨⟨true,124576595⟩,⟨true,123927795⟩⟩, ⟨⟨false,13024880⟩,⟨false,13104234⟩⟩,
        ⟨⟨true,1392728⟩,⟨true,1382676⟩⟩, ⟨⟨false,147856⟩,⟨false,149550⟩⟩,
        ⟨⟨true,16387⟩,⟨true,15676⟩⟩, ⟨⟨false,1508⟩,⟨false,2107⟩⟩, ⟨⟨true,496⟩,⟨false,90⟩⟩], [
        ⟨⟨false,14062409123609⟩,⟨false,14076137480939⟩⟩,
        ⟨⟨true,1232843603601⟩,⟨true,1230453321914⟩⟩,
        ⟨⟨false,118521438632⟩,⟨false,118849420286⟩⟩,
        ⟨⟨true,11820441133⟩,⟨true,11778142605⟩⟩, ⟨⟨false,1201657843⟩,⟨false,1206951362⟩⟩,
        ⟨⟨true,125273818⟩,⟨true,124622300⟩⟩, ⟨⟨false,13099244⟩,⟨false,13178963⟩⟩,
        ⟨⟨true,1400789⟩,⟨true,1390692⟩⟩, ⟨⟨false,148727⟩,⟨false,150427⟩⟩,
        ⟨⟨true,16478⟩,⟨true,15775⟩⟩, ⟨⟨false,1521⟩,⟨false,2122⟩⟩, ⟨⟨true,497⟩,⟨false,89⟩⟩,
        ⟨⟨true,185⟩,⟨false,397⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14074795127704⟩,⟨false,14088533605879⟩⟩, [
        ⟨⟨false,14015565442083⟩,⟨false,14029325692255⟩⟩,
        ⟨⟨true,1226152993718⟩,⟨true,1223764383119⟩⟩,
        ⟨⟨false,117974002294⟩,⟨false,118301301741⟩⟩,
        ⟨⟨true,11754612102⟩,⟨true,11712438966⟩⟩, ⟨⟨false,1195345327⟩,⟨false,1200619898⟩⟩,
        ⟨⟨true,124561485⟩,⟨true,123912551⟩⟩, ⟨⟨false,13025863⟩,⟨false,13105271⟩⟩,
        ⟨⟨true,1392685⟩,⟨true,1382584⟩⟩, ⟨⟨false,147840⟩,⟨false,149582⟩⟩,
        ⟨⟨true,16403⟩,⟨true,15644⟩⟩, ⟨⟨false,1492⟩,⟨false,2139⟩⟩, ⟨⟨true,512⟩,⟨false,122⟩⟩], [
        ⟨⟨false,14074795127704⟩,⟨false,14088533605879⟩⟩,
        ⟨⟨true,1232036851265⟩,⟨true,1229645151921⟩⟩,
        ⟨⟨false,118574213819⟩,⟨false,118902343080⟩⟩,
        ⟨⟨true,11816973592⟩,⟨true,11774661771⟩⟩, ⟨⟨false,1201886657⟩,⟨false,1207181316⟩⟩,
        ⟨⟨true,125258673⟩,⟨true,124607022⟩⟩, ⟨⟨false,13100228⟩,⟨false,13180003⟩⟩,
        ⟨⟨true,1400745⟩,⟨true,1390600⟩⟩, ⟨⟨false,148711⟩,⟨false,150459⟩⟩,
        ⟨⟨true,16494⟩,⟨true,15743⟩⟩, ⟨⟨false,1505⟩,⟨false,2154⟩⟩, ⟨⟨true,513⟩,⟨false,121⟩⟩,
        ⟨⟨true,201⟩,⟨false,429⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14081864041791⟩,⟨false,14095609542208⟩⟩, [
        ⟨⟨false,14022611518936⟩,⟨false,14036378811070⟩⟩,
        ⟨⟨true,1225587478603⟩,⟨true,1223197844405⟩⟩,
        ⟨⟨false,118019521667⟩,⟨false,118346942678⟩⟩,
        ⟨⟨true,11750937530⟩,⟨true,11708751244⟩⟩, ⟨⟨false,1195642815⟩,⟨false,1200918740⟩⟩,
        ⟨⟨true,124537353⟩,⟨true,123888244⟩⟩, ⟨⟨false,13027805⟩,⟨false,13107274⟩⟩,
        ⟨⟨true,1392548⟩,⟨true,1382398⟩⟩, ⟨⟨false,147828⟩,⟨false,149618⟩⟩,
        ⟨⟨true,16419⟩,⟨true,15612⟩⟩, ⟨⟨false,1476⟩,⟨false,2171⟩⟩, ⟨⟨true,528⟩,⟨false,154⟩⟩], [
        ⟨⟨false,14081864041791⟩,⟨false,14095609542208⟩⟩,
        ⟨⟨true,1231469492539⟩,⟨true,1229076769616⟩⟩,
        ⟨⟨false,118619882453⟩,⟨false,118948133415⟩⟩,
        ⟨⟨true,11813286902⟩,⟨true,11770961909⟩⟩, ⟨⟨false,1202185133⟩,⟨false,1207481146⟩⟩,
        ⟨⟨true,125234459⟩,⟨true,124582631⟩⟩, ⟨⟨false,13102181⟩,⟨false,13182011⟩⟩,
        ⟨⟨true,1400608⟩,⟨true,1390414⟩⟩, ⟨⟨false,148699⟩,⟨false,150495⟩⟩,
        ⟨⟨true,16510⟩,⟨true,15711⟩⟩, ⟨⟨false,1489⟩,⟨false,2186⟩⟩, ⟨⟨true,529⟩,⟨false,153⟩⟩,
        ⟨⟨true,217⟩,⟨false,461⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14085863812709⟩,⟨false,14099614009623⟩⟩, [
        ⟨⟨false,14026593039514⟩,⟨false,14040365036923⟩⟩,
        ⟨⟨true,1225207389921⟩,⟨true,1222817031097⟩⟩,
        ⟨⟨false,118055881419⟩,⟨false,118383398770⟩⟩,
        ⟨⟨true,11747452164⟩,⟨true,11705253814⟩⟩, ⟨⟨false,1195977603⟩,⟨false,1201254977⟩⟩,
        ⟨⟨true,124505149⟩,⟨true,123855831⟩⟩, ⟨⟨false,13030890⟩,⟨false,13110425⟩⟩,
        ⟨⟨true,1392272⟩,⟨true,1382071⟩⟩, ⟨⟨false,147833⟩,⟨false,149672⟩⟩,
        ⟨⟨true,16435⟩,⟨true,15580⟩⟩, ⟨⟨false,1460⟩,⟨false,2203⟩⟩, ⟨⟨true,544⟩,⟨false,186⟩⟩], [
        ⟨⟨false,14085863812709⟩,⟨false,14099614009623⟩⟩,
        ⟨⟨true,1231087654358⟩,⟨true,1228694206326⟩⟩,
        ⟨⟨false,118656410258⟩,⟨false,118984757745⟩⟩,
        ⟨⟨true,11809785356⟩,⟨true,11767448269⟩⟩, ⟨⟨false,1202521480⟩,⟨false,1207818951⟩⟩,
        ⟨⟨true,125202102⟩,⟨true,124550067⟩⟩, ⟨⟨false,13105280⟩,⟨false,13185176⟩⟩,
        ⟨⟨true,1400329⟩,⟨true,1390087⟩⟩, ⟨⟨false,148705⟩,⟨false,150549⟩⟩,
        ⟨⟨true,16526⟩,⟨true,15679⟩⟩, ⟨⟨false,1473⟩,⟨false,2218⟩⟩, ⟨⟨true,545⟩,⟨false,185⟩⟩,
        ⟨⟨true,233⟩,⟨false,493⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14088107583356⟩,⟨false,14101860830691⟩⟩, [
        ⟨⟨false,14028823052343⟩,⟨false,14042598102221⟩⟩,
        ⟨⟨true,1224960431370⟩,⟨true,1222569570699⟩⟩,
        ⟨⟨false,118083272944⟩,⟨false,118410864494⟩⟩,
        ⟨⟨true,11744409323⟩,⟨true,11702200539⟩⟩, ⟨⟨false,1196316139⟩,⟨false,1201594952⟩⟩,
        ⟨⟨true,124467443⟩,⟨true,123817897⟩⟩, ⟨⟨false,13035076⟩,⟨false,13114684⟩⟩,
        ⟨⟨true,1391826⟩,⟨true,1381573⟩⟩, ⟨⟨false,147861⟩,⟨false,149749⟩⟩,
        ⟨⟨true,16451⟩,⟨true,15548⟩⟩, ⟨⟨false,1444⟩,⟨false,2235⟩⟩, ⟨⟨true,560⟩,⟨false,218⟩⟩], [
        ⟨⟨false,14088107583356⟩,⟨false,14101860830691⟩⟩,
        ⟨⟨true,1230839167452⟩,⟨true,1228445216752⟩⟩,
        ⟨⟨false,118683971832⟩,⟨false,119012393730⟩⟩,
        ⟨⟨true,11806723563⟩,⟨true,11764376004⟩⟩, ⟨⟨false,1202862129⟩,⟨false,1208161045⟩⟩,
        ⟨⟨true,125164162⟩,⟨true,124511894⟩⟩, ⟨⟨false,13109494⟩,⟨false,13189459⟩⟩,
        ⟨⟨true,1399879⟩,⟨true,1389586⟩⟩, ⟨⟨false,148734⟩,⟨false,150626⟩⟩,
        ⟨⟨true,16542⟩,⟨true,15647⟩⟩, ⟨⟨false,1457⟩,⟨false,2250⟩⟩, ⟨⟨true,561⟩,⟨false,217⟩⟩,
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
        (hz : (⟨⟨false,157073089682⟩,⟨false,166890157788⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,157073089682⟩,⟨false,166890157788⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z64B0
