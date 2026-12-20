import Discharge.CalEarly.P3Z85D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z85B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z85D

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

private def midA : Iv := ⟨⟨false,22682843310376⟩,⟨false,22684882089349⟩⟩
private def halfA : Iv := ⟨⟨false,4015030179412⟩,⟨false,4015093481101⟩⟩
private def midB : Iv := ⟨⟨false,30734964359102⟩,⟨false,30736015399434⟩⟩
private def halfB : Iv := ⟨⟨false,4036039828982⟩,⟨false,4037090869314⟩⟩
private def midDiff : Iv := ⟨⟨true,8052121048729⟩,⟨true,8051133310082⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140651670487⟩,⟨true,4140595108932⟩⟩,
    ⟨⟨false,132047042175⟩,⟨false,132047968536⟩⟩, ⟨⟨false,1179656129⟩,⟨false,1179747011⟩⟩,
    ⟨⟨true,13613610⟩,⟨true,13613480⟩⟩, ⟨⟨true,1047738⟩,⟨true,1047644⟩⟩,
    ⟨⟨false,10895⟩,⟨false,10899⟩⟩, ⟨⟨false,1362⟩,⟨false,1366⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140597037480⟩,⟨false,4140649777793⟩⟩,
    ⟨⟨false,128112908619⟩,⟨false,128148925017⟩⟩, ⟨⟨false,1387382928⟩,⟨false,1388054118⟩⟩,
    ⟨⟨true,11181323⟩,⟨true,11168609⟩⟩, ⟨⟨true,1182017⟩,⟨true,1180739⟩⟩,
    ⟨⟨false,4085⟩,⟨false,4109⟩⟩, ⟨⟨false,1714⟩,⟨false,1723⟩⟩, ⟨⟨false,17⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1839975531626⟩,⟨false,1840581505155⟩⟩, [
        ⟨⟨false,1828415810973⟩,⟨false,1829027988539⟩⟩,
        ⟨⟨true,205209067438⟩,⟨true,205039226736⟩⟩,
        ⟨⟨false,23024782451⟩,⟨false,23055451189⟩⟩, ⟨⟨true,2593860930⟩,⟨true,2589081771⟩⟩,
        ⟨⟨false,291529013⟩,⟨false,292219994⟩⟩, ⟨⟨true,32965283⟩,⟨true,32869772⟩⟩,
        ⟨⟨false,3710917⟩,⟨false,3723757⟩⟩, ⟨⟨true,421199⟩,⟨true,419484⟩⟩,
        ⟨⟨false,47467⟩,⟨false,47714⟩⟩, ⟨⟨true,5433⟩,⟨true,5356⟩⟩,
        ⟨⟨false,585⟩,⟨false,639⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1839975531626⟩,⟨false,1840581505155⟩⟩,
        ⟨⟨true,206508911525⟩,⟨true,206339099980⟩⟩,
        ⟨⟨false,23171148549⟩,⟨false,23201890750⟩⟩, ⟨⟨true,2610380887⟩,⟨true,2605584624⟩⟩,
        ⟨⟨false,293392168⟩,⟨false,294086096⟩⟩, ⟨⟨true,33176358⟩,⟨true,33080391⟩⟩,
        ⟨⟨false,3734759⟩,⟨false,3747661⟩⟩, ⟨⟨true,423909⟩,⟨true,422184⟩⟩,
        ⟨⟨false,47772⟩,⟨false,48025⟩⟩, ⟨⟨true,5469⟩,⟨true,5392⟩⟩,
        ⟨⟨false,588⟩,⟨false,643⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3178602589898⟩,⟨false,3179598512644⟩⟩, [
        ⟨⟨false,3160661367719⟩,⟨false,3161667942898⟩⟩,
        ⟨⟨true,335373092227⟩,⟨true,335091081683⟩⟩,
        ⟨⟨false,35743501209⟩,⟨false,35792512844⟩⟩, ⟨⟨true,3842507313⟩,⟨true,3835191971⟩⟩,
        ⟨⟨false,413834490⟩,⟨false,414848614⟩⟩, ⟨⟨true,45029958⟩,⟨true,44895183⟩⟩,
        ⟨⟨false,4895325⟩,⟨false,4912810⟩⟩, ⟨⟨true,538605⟩,⟨true,536324⟩⟩,
        ⟨⟨false,58994⟩,⟨false,59344⟩⟩, ⟨⟨true,6606⟩,⟨true,6475⟩⟩,
        ⟨⟨false,674⟩,⟨false,776⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3178602589898⟩,⟨false,3179598512644⟩⟩,
        ⟨⟨true,337298101042⟩,⟨true,337016184104⟩⟩,
        ⟨⟨false,35951233907⟩,⟨false,36000349935⟩⟩, ⟨⟨true,3865067842⟩,⟨true,3857728610⟩⟩,
        ⟨⟨false,416291939⟩,⟨false,417310055⟩⟩, ⟨⟨true,45299806⟩,⟨true,45164438⟩⟩,
        ⟨⟨false,4924962⟩,⟨false,4942529⟩⟩, ⟨⟨true,541891⟩,⟨true,539597⟩⟩,
        ⟨⟨false,59356⟩,⟨false,59709⟩⟩, ⟨⟨true,6651⟩,⟨true,6516⟩⟩,
        ⟨⟨false,677⟩,⟨false,782⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4144409095954⟩,⟨false,4145649676708⟩⟩, [
        ⟨⟨false,4123132044239⟩,⟨false,4124386280459⟩⟩,
        ⟨⟨true,415357580345⟩,⟨true,415001813724⟩⟩,
        ⟨⟨false,42395174961⟩,⟨false,42454873084⟩⟩, ⟨⟨true,4398861407⟩,⟨true,4390264759⟩⟩,
        ⟨⟨false,460269324⟩,⟨false,461424103⟩⟩, ⟨⟨true,48938610⟩,⟨true,48789138⟩⟩,
        ⟨⟨false,5222627⟩,⟨false,5241628⟩⟩, ⟨⟨true,566345⟩,⟨true,563888⟩⟩,
        ⟨⟨false,61300⟩,⟨false,61710⟩⟩, ⟨⟨true,6830⟩,⟨true,6647⟩⟩,
        ⟨⟨false,666⟩,⟨false,817⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4144409095954⟩,⟨false,4145649676708⟩⟩,
        ⟨⟨true,417560906636⟩,⟨true,417205288293⟩⟩,
        ⟨⟨false,42626195159⟩,⟨false,42686009910⟩⟩, ⟨⟨true,4423377281⟩,⟨true,4414754271⟩⟩,
        ⟨⟨false,462890931⟩,⟨false,464050033⟩⟩, ⟨⟨true,49222328⟩,⟨true,49072222⟩⟩,
        ⟨⟨false,5253431⟩,⟨false,5272518⟩⟩, ⟨⟨true,569730⟩,⟨true,567259⟩⟩,
        ⟨⟨false,61670⟩,⟨false,62084⟩⟩, ⟨⟨true,6876⟩,⟨true,6689⟩⟩,
        ⟨⟨false,669⟩,⟨false,823⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4835449799659⟩,⟨false,4836839217827⟩⟩, [
        ⟨⟨false,4812551135908⟩,⟨false,4813956113160⟩⟩,
        ⟨⟨true,462538180238⟩,⟨true,462133996225⟩⟩,
        ⟨⟨false,45629624800⟩,⟨false,45695343823⟩⟩, ⟨⟨true,4622260492⟩,⟨true,4613057471⟩⟩,
        ⟨⟨false,475671482⟩,⟨false,476881864⟩⟩, ⟨⟨true,50012022⟩,⟨true,49857688⟩⟩,
        ⟨⟨false,5296999⟩,⟨false,5316441⟩⟩, ⟨⟨true,571597⟩,⟨true,569063⟩⟩,
        ⟨⟨false,61641⟩,⟨false,62102⟩⟩, ⟨⟨true,6879⟩,⟨true,6648⟩⟩,
        ⟨⟨false,650⟩,⟨false,849⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4835449799659⟩,⟨false,4836839217827⟩⟩,
        ⟨⟨true,464853171130⟩,⟨true,464449169899⟩⟩,
        ⟨⟨false,45868367056⟩,⟨false,45934207193⟩⟩, ⟨⟨true,4647312907⟩,⟨true,4638082724⟩⟩,
        ⟨⟨false,478330388⟩,⟨false,479545178⟩⟩, ⟨⟨true,50298353⟩,⟨true,50143374⟩⟩,
        ⟨⟨false,5327986⟩,⟨false,5347514⟩⟩, ⟨⟨true,574993⟩,⟨true,572444⟩⟩,
        ⟨⟨false,62011⟩,⟨false,62477⟩⟩, ⟨⟨true,6925⟩,⟨true,6690⟩⟩,
        ⟨⟨false,653⟩,⟨false,855⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5325792941582⟩,⟨false,5327269390897⟩⟩, [
        ⟨⟨false,5302183749925⟩,⟨false,5303676875511⟩⟩,
        ⟨⟨true,488830989038⟩,⟨true,488395003376⟩⟩,
        ⟨⟨false,47046893601⟩,⟨false,47115845555⟩⟩, ⟨⟨true,4699472890⟩,⟨true,4690008923⟩⟩,
        ⟨⟨false,479874023⟩,⟨false,481103518⟩⟩, ⟨⟨true,50244163⟩,⟨true,50088473⟩⟩,
        ⟨⟨false,5309724⟩,⟨false,5329290⟩⟩, ⟨⟨true,572333⟩,⟨true,569745⟩⟩,
        ⟨⟨false,61656⟩,⟨false,62165⟩⟩, ⟨⟨true,6911⟩,⟨true,6632⟩⟩,
        ⟨⟨false,634⟩,⟨false,881⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5325792941582⟩,⟨false,5327269390897⟩⟩,
        ⟨⟨true,491184541107⟩,⟨true,490748755605⟩⟩,
        ⟨⟨false,47287742760⟩,⟨false,47356817314⟩⟩, ⟨⟨true,4724641233⟩,⟨true,4715149887⟩⟩,
        ⟨⟨false,482539317⟩,⟨false,483773246⟩⟩, ⟨⟨true,50530852⟩,⟨true,50374513⟩⟩,
        ⟨⟨false,5340731⟩,⟨false,5360382⟩⟩, ⟨⟨true,575730⟩,⟨true,573128⟩⟩,
        ⟨⟨false,62026⟩,⟨false,62540⟩⟩, ⟨⟨true,6957⟩,⟨true,6674⟩⟩,
        ⟨⟨false,637⟩,⟨false,887⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5670840974349⟩,⟨false,5672365608250⟩⟩, [
        ⟨⟨false,5646967877664⟩,⟨false,5648509775913⟩⟩,
        ⟨⟨true,502241359449⟩,⟨true,501784412178⟩⟩,
        ⟨⟨false,47573101000⟩,⟨false,47643660677⟩⟩, ⟨⟨true,4720485500⟩,⟨true,4710925058⟩⟩,
        ⟨⟨false,480714314⟩,⟨false,481949076⟩⟩, ⟨⟨true,50278544⟩,⟨true,50122553⟩⟩,
        ⟨⟨false,5311099⟩,⟨false,5330722⟩⟩, ⟨⟨true,572416⟩,⟨true,569778⟩⟩,
        ⟨⟨false,61640⟩,⟨false,62197⟩⟩, ⟨⟨true,6943⟩,⟨true,6616⟩⟩,
        ⟨⟨false,618⟩,⟨false,913⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5670840974349⟩,⟨false,5672365608250⟩⟩,
        ⟨⟨true,504605394633⟩,⟨true,504148654182⟩⟩,
        ⟨⟨false,47814371581⟩,⟨false,47885054288⟩⟩, ⟨⟨true,4745670987⟩,⟨true,4736083123⟩⟩,
        ⟨⟨false,483380305⟩,⟨false,484619507⟩⟩, ⟨⟨true,50565261⟩,⟨true,50408623⟩⟩,
        ⟨⟨false,5342107⟩,⟨false,5361815⟩⟩, ⟨⟨true,575814⟩,⟨true,573161⟩⟩,
        ⟨⟨false,62010⟩,⟨false,62572⟩⟩, ⟨⟨true,6989⟩,⟨true,6658⟩⟩,
        ⟨⟨false,621⟩,⟨false,919⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5911632932621⟩,⟨false,5913182090901⟩⟩, [
        ⟨⟨false,5887688196757⟩,⟨false,5889254873955⟩⟩,
        ⟨⟨true,508024305949⟩,⟨true,507553451287⟩⟩,
        ⟨⟨false,47715756208⟩,⟨false,47787005604⟩⟩, ⟨⟨true,4724139360⟩,⟨true,4714552134⟩⟩,
        ⟨⟨false,480808767⟩,⟨false,482044509⟩⟩, ⟨⟨true,50281107⟩,⟨true,50125043⟩⟩,
        ⟨⟨false,5311142⟩,⟨false,5330814⟩⟩, ⟨⟨true,572448⟩,⟨true,569762⟩⟩,
        ⟨⟨false,61624⟩,⟨false,62229⟩⟩, ⟨⟨true,6975⟩,⟨true,6600⟩⟩,
        ⟨⟨false,602⟩,⟨false,945⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5911632932621⟩,⟨false,5913182090901⟩⟩,
        ⟨⟨true,510390160905⟩,⟨true,509919514601⟩⟩,
        ⟨⟨false,47957074220⟩,⟨false,48028446743⟩⟩, ⟨⟨true,4749326114⟩,⟨true,4739711458⟩⟩,
        ⟨⟨false,483474791⟩,⟨false,484714978⟩⟩, ⟨⟨true,50567825⟩,⟨true,50411115⟩⟩,
        ⟨⟨false,5342150⟩,⟨false,5361907⟩⟩, ⟨⟨true,575846⟩,⟨true,573145⟩⟩,
        ⟨⟨false,61994⟩,⟨false,62604⟩⟩, ⟨⟨true,7021⟩,⟨true,6642⟩⟩,
        ⟨⟨false,605⟩,⟨false,951⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6078276047099⟩,⟨false,6079835886992⟩⟩, [
        ⟨⟨false,6054322904847⟩,⟨false,6055900324041⟩⟩,
        ⟨⟨true,509538206541⟩,⟨true,509058038845⟩⟩,
        ⟨⟨false,47732411305⟩,⟨false,47803853995⟩⟩, ⟨⟨true,4724346954⟩,⟨true,4714756179⟩⟩,
        ⟨⟨false,480811398⟩,⟨false,482047240⟩⟩, ⟨⟨true,50281171⟩,⟨true,50125058⟩⟩,
        ⟨⟨false,5311126⟩,⟨false,5330846⟩⟩, ⟨⟨true,572480⟩,⟨true,569746⟩⟩,
        ⟨⟨false,61608⟩,⟨false,62261⟩⟩, ⟨⟨true,7007⟩,⟨true,6584⟩⟩,
        ⟨⟨false,586⟩,⟨false,977⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6078276047099⟩,⟨false,6079835886992⟩⟩,
        ⟨⟨true,511904164398⟩,⟨true,511424205079⟩⟩,
        ⟨⟨false,47973730651⟩,⟨false,48045296480⟩⟩, ⟨⟨true,4749533724⟩,⟨true,4739915522⟩⟩,
        ⟨⟨false,483477422⟩,⟨false,484717709⟩⟩, ⟨⟨true,50567889⟩,⟨true,50411130⟩⟩,
        ⟨⟨false,5342134⟩,⟨false,5361939⟩⟩, ⟨⟨true,575878⟩,⟨true,573129⟩⟩,
        ⟨⟨false,61978⟩,⟨false,62636⟩⟩, ⟨⟨true,7053⟩,⟨true,6626⟩⟩,
        ⟨⟨false,589⟩,⟨false,983⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6192644865360⟩,⟨false,6194211993791⟩⟩, [
        ⟨⟨false,6168688618515⟩,⟨false,6170273356244⟩⟩,
        ⟨⟨true,508861203889⟩,⟨true,508374717004⟩⟩,
        ⟨⟨false,47738548185⟩,⟨false,47810075182⟩⟩, ⟨⟨true,4724284222⟩,⟨true,4714692179⟩⟩,
        ⟨⟨false,480812067⟩,⟨false,482047971⟩⟩, ⟨⟨true,50281184⟩,⟨true,50125023⟩⟩,
        ⟨⟨false,5311110⟩,⟨false,5330878⟩⟩, ⟨⟨true,572497⟩,⟨true,569715⟩⟩,
        ⟨⟨false,61592⟩,⟨false,62293⟩⟩, ⟨⟨true,7024⟩,⟨true,6553⟩⟩,
        ⟨⟨false,570⟩,⟨false,1009⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6192644865360⟩,⟨false,6194211993791⟩⟩,
        ⟨⟨true,511227129920⟩,⟨true,510740851700⟩⟩,
        ⟨⟨false,47979867880⟩,⟨false,48051518016⟩⟩, ⟨⟨true,4749470988⟩,⟨true,4739851516⟩⟩,
        ⟨⟨false,483478091⟩,⟨false,484718440⟩⟩, ⟨⟨true,50567902⟩,⟨true,50411095⟩⟩,
        ⟨⟨false,5342118⟩,⟨false,5361971⟩⟩, ⟨⟨true,575895⟩,⟨true,573098⟩⟩,
        ⟨⟨false,61962⟩,⟨false,62668⟩⟩, ⟨⟨true,7070⟩,⟨true,6595⟩⟩,
        ⟨⟨false,573⟩,⟨false,1015⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6270484652767⟩,⟨false,6272060022844⟩⟩, [
        ⟨⟨false,6246510439520⟩,⟨false,6248103502311⟩⟩,
        ⟨⟨true,507227635536⟩,⟨true,506736798409⟩⟩,
        ⟨⟨false,47774305822⟩,⟨false,47846006728⟩⟩, ⟨⟨true,4723471431⟩,⟨true,4713873338⟩⟩,
        ⟨⟨false,480831151⟩,⟨false,482067273⟩⟩, ⟨⟨true,50280744⟩,⟨true,50124533⟩⟩,
        ⟨⟨false,5311100⟩,⟨false,5330916⟩⟩, ⟨⟨true,572513⟩,⟨true,569683⟩⟩,
        ⟨⟨false,61576⟩,⟨false,62325⟩⟩, ⟨⟨true,7040⟩,⟨true,6521⟩⟩,
        ⟨⟨false,554⟩,⟨false,1041⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6270484652767⟩,⟨false,6272060022844⟩⟩,
        ⟨⟨true,509593153058⟩,⟨true,509102525687⟩⟩,
        ⟨⟨false,48015635115⟩,⟨false,48087459159⟩⟩, ⟨⟨true,4748657964⟩,⟨true,4739032441⟩⟩,
        ⟨⟨false,483497181⟩,⟨false,484737746⟩⟩, ⟨⟨true,50567462⟩,⟨true,50410605⟩⟩,
        ⟨⟨false,5342108⟩,⟨false,5362009⟩⟩, ⟨⟨true,575911⟩,⟨true,573066⟩⟩,
        ⟨⟨false,61946⟩,⟨false,62700⟩⟩, ⟨⟨true,7086⟩,⟨true,6563⟩⟩,
        ⟨⟨false,557⟩,⟨false,1047⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6323023260646⟩,⟨false,6324606424413⟩⟩, [
        ⟨⟨false,6299014169655⟩,⟨false,6300615122995⟩⟩,
        ⟨⟨true,505330727915⟩,⟨true,504836860288⟩⟩,
        ⟨⟨false,47843836012⟩,⟨false,47915744971⟩⟩, ⟨⟨true,4720886809⟩,⟨true,4711277367⟩⟩,
        ⟨⟨false,480928505⟩,⟨false,482165241⟩⟩, ⟨⟨true,50277052⟩,⟨true,50120766⟩⟩,
        ⟨⟨false,5311220⟩,⟨false,5331085⟩⟩, ⟨⟨true,572529⟩,⟨true,569651⟩⟩,
        ⟨⟨false,61560⟩,⟨false,62357⟩⟩, ⟨⟨true,7056⟩,⟨true,6489⟩⟩,
        ⟨⟨false,538⟩,⟨false,1073⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6323023260646⟩,⟨false,6324606424413⟩⟩,
        ⟨⟨true,507694948940⟩,⟨true,507201292835⟩⟩,
        ⟨⟨false,48085214157⟩,⟨false,48157246247⟩⟩, ⟨⟨true,4746071477⟩,⟨true,4736434603⟩⟩,
        ⟨⟨false,483594607⟩,⟨false,484835785⟩⟩, ⟨⟨true,50563767⟩,⟨true,50406834⟩⟩,
        ⟨⟨false,5342228⟩,⟨false,5362178⟩⟩, ⟨⟨true,575927⟩,⟨true,573034⟩⟩,
        ⟨⟨false,61930⟩,⟨false,62732⟩⟩, ⟨⟨true,7102⟩,⟨true,6531⟩⟩,
        ⟨⟨false,541⟩,⟨false,1079⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6358190509333⟩,⟨false,6359780394122⟩⟩, [
        ⟨⟨false,6334134683572⟩,⟨false,6335742447331⟩⟩,
        ⟨⟨true,503527901359⟩,⟨true,503031900825⟩⟩,
        ⟨⟨false,47937049573⟩,⟨false,48009164106⟩⟩, ⟨⟨true,4716032516⟩,⟨true,4706407678⟩⟩,
        ⟨⟨false,481183068⟩,⟨false,482420894⟩⟩, ⟨⟨true,50263632⟩,⟨true,50107232⟩⟩,
        ⟨⟨false,5311912⟩,⟨false,5331829⟩⟩, ⟨⟨true,572514⟩,⟨true,569588⟩⟩,
        ⟨⟨false,61544⟩,⟨false,62389⟩⟩, ⟨⟨true,7072⟩,⟨true,6457⟩⟩,
        ⟨⟨false,522⟩,⟨false,1105⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6358190509333⟩,⟨false,6359780394122⟩⟩,
        ⟨⟨true,505889688673⟩,⟨true,505393901727⟩⟩,
        ⟨⟨false,48178555360⟩,⟨false,48250793028⟩⟩, ⟨⟨true,4741210441⟩,⟨true,4731558171⟩⟩,
        ⟨⟨false,483849525⟩,⟨false,485091799⟩⟩, ⟨⟨true,50550328⟩,⟨true,50393281⟩⟩,
        ⟨⟨false,5342922⟩,⟨false,5362923⟩⟩, ⟨⟨true,575912⟩,⟨true,572971⟩⟩,
        ⟨⟨false,61914⟩,⟨false,62764⟩⟩, ⟨⟨true,7118⟩,⟨true,6499⟩⟩,
        ⟨⟨false,525⟩,⟨false,1111⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6381534824335⟩,⟨false,6383130176391⟩⟩, [
        ⟨⟨false,6357426975174⟩,⟨false,6359040279400⟩⟩,
        ⟨⟨true,501976608116⟩,⟨true,501479094708⟩⟩,
        ⟨⟨false,48040812976⟩,⟨false,48113112208⟩⟩, ⟨⟨true,4709061782⟩,⟨true,4699419159⟩⟩,
        ⟨⟨false,481653354⟩,⟨false,482892767⟩⟩, ⟨⟨true,50231791⟩,⟨true,50075214⟩⟩,
        ⟨⟨false,5314056⟩,⟨false,5334031⟩⟩, ⟨⟨true,572391⟩,⟨true,569416⟩⟩,
        ⟨⟨false,61530⟩,⟨false,62423⟩⟩, ⟨⟨true,7088⟩,⟨true,6425⟩⟩,
        ⟨⟨false,506⟩,⟨false,1137⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6381534824335⟩,⟨false,6383130176391⟩⟩,
        ⟨⟨true,504334900631⟩,⟨true,503837602792⟩⟩,
        ⟨⟨false,48282554555⟩,⟨false,48354976960⟩⟩, ⟨⟨true,4734223729⟩,⟨true,4724553662⟩⟩,
        ⟨⟨false,484320899⟩,⟨false,485564760⟩⟩, ⟨⟨true,50518412⟩,⟨true,50361191⟩⟩,
        ⟨⟨false,5345071⟩,⟨false,5365132⟩⟩, ⟨⟨true,575789⟩,⟨true,572799⟩⟩,
        ⟨⟨false,61900⟩,⟨false,62798⟩⟩, ⟨⟨true,7134⟩,⟨true,6467⟩⟩,
        ⟨⟨false,509⟩,⟨false,1143⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6396902450489⟩,⟨false,6398502068572⟩⟩, [
        ⟨⟨false,6372742890700⟩,⟨false,6374360516150⟩⟩,
        ⟨⟨true,500721720020⟩,⟨true,500223117722⟩⟩,
        ⟨⟨false,48143924550⟩,⟨false,48216380771⟩⟩, ⟨⟨true,4700564746⟩,⟨true,4690903743⟩⟩,
        ⟨⟨false,482355575⟩,⟨false,483596968⟩⟩, ⟨⟨true,50173612⟩,⟨true,50016790⟩⟩,
        ⟨⟨false,5318869⟩,⟨false,5338911⟩⟩, ⟨⟨true,572013⟩,⟨true,568987⟩⟩,
        ⟨⟨false,61540⟩,⟨false,62481⟩⟩, ⟨⟨true,7104⟩,⟨true,6393⟩⟩,
        ⟨⟨false,490⟩,⟨false,1169⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6396902450489⟩,⟨false,6398502068572⟩⟩,
        ⟨⟨true,503075751214⟩,⟨true,502577366314⟩⟩,
        ⟨⟨false,48386018299⟩,⟨false,48458597775⟩⟩, ⟨⟨true,4725697504⟩,⟨true,4716009032⟩⟩,
        ⟨⟨false,485025546⟩,⟨false,486271391⟩⟩, ⟨⟨true,50460030⟩,⟨true,50302566⟩⟩,
        ⟨⟨false,5349900⟩,⟨false,5370029⟩⟩, ⟨⟨true,575409⟩,⟨true,572369⟩⟩,
        ⟨⟨false,61910⟩,⟨false,62856⟩⟩, ⟨⟨true,7150⟩,⟨true,6435⟩⟩,
        ⟨⟨false,493⟩,⟨false,1175⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6406935093247⟩,⟨false,6408537934892⟩⟩, [
        ⟨⟨false,6382727977488⟩,⟨false,6384348865435⟩⟩,
        ⟨⟨true,499749883010⟩,⟨true,499250483944⟩⟩,
        ⟨⟨false,48238705828⟩,⟨false,48311290669⟩⟩, ⟨⟨true,4691301854⟩,⟨true,4681623186⟩⟩,
        ⟨⟨false,483262702⟩,⟨false,484506319⟩⟩, ⟨⟨true,50084614⟩,⟨true,49927485⟩⟩,
        ⟨⟨false,5327599⟩,⟨false,5347721⟩⟩, ⟨⟨true,571175⟩,⟨true,568096⟩⟩,
        ⟨⟨false,61601⟩,⟨false,62590⟩⟩, ⟨⟨true,7120⟩,⟨true,6361⟩⟩,
        ⟨⟨false,474⟩,⟨false,1201⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6406935093247⟩,⟨false,6408537934892⟩⟩,
        ⟨⟨true,502099266499⟩,⟨true,501600086199⟩⟩,
        ⟨⟨false,48481254723⟩,⟨false,48553962959⟩⟩, ⟨⟨true,4716389947⟩,⟨true,4706683772⟩⟩,
        ⟨⟨false,485937064⟩,⟨false,487185141⟩⟩, ⟨⟨true,50370601⟩,⟨true,50212826⟩⟩,
        ⟨⟨false,5358673⟩,⟨false,5378879⟩⟩, ⟨⟨true,574563⟩,⟨true,571473⟩⟩,
        ⟨⟨false,61971⟩,⟨false,62965⟩⟩, ⟨⟨true,7166⟩,⟨true,6403⟩⟩,
        ⟨⟨false,477⟩,⟨false,1207⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6413430506951⟩,⟨false,6415035721553⟩⟩, [
        ⟨⟨false,6389182106355⟩,⟨false,6390805393038⟩⟩,
        ⟨⟨true,499021943654⟩,⟨true,498521963988⟩⟩,
        ⟨⟨false,48320934092⟩,⟨false,48393621453⟩⟩, ⟨⟨true,4681999040⟩,⟨true,4672304291⟩⟩,
        ⟨⟨false,484316789⟩,⟨false,485562760⟩⟩, ⟨⟨true,49965008⟩,⟨true,49807520⟩⟩,
        ⟨⟨false,5341172⟩,⟨false,5361385⟩⟩, ⟨⟨true,569652⟩,⟨true,566518⟩⟩,
        ⟨⟨false,61755⟩,⟨false,62792⟩⟩, ⟨⟨true,7124⟩,⟨true,6317⟩⟩,
        ⟨⟨false,458⟩,⟨false,1233⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6413430506951⟩,⟨false,6415035721553⟩⟩,
        ⟨⟨true,501366656304⟩,⟨true,500866896224⟩⟩,
        ⟨⟨false,48564012236⟩,⟨false,48636823167⟩⟩, ⟨⟨true,4707027069⟩,⟨true,4697304768⟩⟩,
        ⟨⟨false,486997981⟩,⟨false,488248414⟩⟩, ⟨⟨true,50250217⟩,⟨true,50092081⟩⟩,
        ⟨⟨false,5372335⟩,⟨false,5392631⟩⟩, ⟨⟨true,573028⟩,⟨true,569886⟩⟩,
        ⟨⟨false,62125⟩,⟨false,63167⟩⟩, ⟨⟨true,7170⟩,⟨true,6359⟩⟩,
        ⟨⟨false,461⟩,⟨false,1239⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5126244112466⟩,⟨false,5132417328125⟩⟩, [
        ⟨⟨false,5095941756575⟩,⟨false,5102119935923⟩⟩,
        ⟨⟨true,555224138310⟩,⟨true,554125608524⟩⟩,
        ⟨⟨false,60336137983⟩,⟨false,60502855860⟩⟩, ⟨⟨true,6601878135⟩,⟨true,6578494317⟩⟩,
        ⟨⟨false,718205194⟩,⟨false,721334341⟩⟩, ⟨⟨true,78917955⟩,⟨true,78512008⟩⟩,
        ⟨⟨false,8593701⟩,⟨false,8645252⟩⟩, ⟨⟨true,948286⟩,⟨true,941815⟩⟩,
        ⟨⟨false,103330⟩,⟨false,104163⟩⟩, ⟨⟨true,11474⟩,⟨true,11331⟩⟩,
        ⟨⟨false,1221⟩,⟨false,1285⟩⟩, ⟨⟨true,168⟩,⟨true,112⟩⟩], [
        ⟨⟨false,5126244112466⟩,⟨false,5132417328125⟩⟩,
        ⟨⟨true,558530119973⟩,⟨true,557429522194⟩⟩,
        ⟨⟨false,60696844556⟩,⟨false,60864076877⟩⟩, ⟨⟨true,6641398011⟩,⟨true,6617925971⟩⟩,
        ⟨⟨false,722521313⟩,⟨false,725663661⟩⟩, ⟨⟨true,79392827⟩,⟨true,78985041⟩⟩,
        ⟨⟨false,8645604⟩,⟨false,8697408⟩⟩, ⟨⟨true,954020⟩,⟨true,947519⟩⟩,
        ⟨⟨false,103955⟩,⟨false,104795⟩⟩, ⟨⟨true,11545⟩,⟨true,11404⟩⟩,
        ⟨⟨false,1231⟩,⟨false,1295⟩⟩, ⟨⟨true,168⟩,⟨true,112⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8382590462963⟩,⟨false,8392200900575⟩⟩, [
        ⟨⟨false,8337655613491⟩,⟨false,8347277146720⟩⟩,
        ⟨⟨true,862947190779⟩,⟨true,861264819252⟩⟩,
        ⟨⟨false,89488625097⟩,⟨false,89735610991⟩⟩, ⟨⟨true,9383866895⟩,⟨true,9350449094⟩⟩,
        ⟨⟨false,982236716⟩,⟨false,986554126⟩⟩, ⟨⟨true,104246442⟩,⟨true,103704544⟩⟩,
        ⟨⟨false,11001489⟩,⟨false,11068257⟩⟩, ⟨⟨true,1180480⟩,⟨true,1172307⟩⟩,
        ⟨⟨false,125417⟩,⟨false,126464⟩⟩, ⟨⟨true,13642⟩,⟨true,13429⟩⟩,
        ⟨⟨false,1399⟩,⟨false,1519⟩⟩, ⟨⟨true,214⟩,⟨true,105⟩⟩], [
        ⟨⟨false,8382590462963⟩,⟨false,8392200900575⟩⟩,
        ⟨⟨true,867645128912⟩,⟨true,865960069064⟩⟩,
        ⟨⟨false,89981858851⟩,⟨false,90229534717⟩⟩, ⟨⟨true,9436059971⟩,⟨true,9402525919⟩⟩,
        ⟨⟨false,987761420⟩,⟨false,992095809⟩⟩, ⟨⟨true,104837486⟩,⟨true,104293280⟩⟩,
        ⟨⟨false,11064487⟩,⟨false,11131561⟩⟩, ⟨⟨true,1187285⟩,⟨true,1179078⟩⟩,
        ⟨⟨false,126144⟩,⟨false,127199⟩⟩, ⟨⟨true,13722⟩,⟨true,13512⟩⟩,
        ⟨⟨false,1411⟩,⟨false,1529⟩⟩, ⟨⟨true,214⟩,⟨true,105⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10433781171008⟩,⟨false,10445251879035⟩⟩, [
        ⟨⟨false,10382154114268⟩,⟨false,10393640698915⟩⟩,
        ⟨⟨true,1028185689641⟩,⟨true,1026198876898⟩⟩,
        ⟨⟨false,102827558800⟩,⟨false,103111866399⟩⟩,
        ⟨⟨true,10469381462⟩,⟨true,10431887902⟩⟩, ⟨⟨false,1070125383⟩,⟨false,1074861050⟩⟩,
        ⟨⟨true,111447398⟩,⟨true,110864177⟩⟩, ⟨⟨false,11586065⟩,⟨false,11656835⟩⟩,
        ⟨⟨true,1228713⟩,⟨true,1220132⟩⟩, ⟨⟨false,129318⟩,⟨false,130446⟩⟩,
        ⟨⟨true,13993⟩,⟨true,13727⟩⟩, ⟨⟨false,1400⟩,⟨false,1569⟩⟩, ⟨⟨true,246⟩,⟨true,89⟩⟩], [
        ⟨⟨false,10433781171008⟩,⟨false,10445251879035⟩⟩,
        ⟨⟨true,1033426333218⟩,⟨true,1031436693397⟩⟩,
        ⟨⟨false,103364887328⟩,⟨false,103649939756⟩⟩,
        ⟨⟨true,10525174727⟩,⟨true,10487556833⟩⟩, ⟨⟨false,1075943386⟩,⟨false,1080696998⟩⟩,
        ⟨⟨true,112062551⟩,⟨true,111476915⟩⟩, ⟨⟨false,11651032⟩,⟨false,11722124⟩⟩,
        ⟨⟨true,1235681⟩,⟨true,1227063⟩⟩, ⟨⟨false,130058⟩,⟨false,131195⟩⟩,
        ⟨⟨true,14074⟩,⟨true,13810⟩⟩, ⟨⟨false,1412⟩,⟨false,1579⟩⟩, ⟨⟨true,246⟩,⟨true,89⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11715006840120⟩,⟨false,11727449187897⟩⟩, [
        ⟨⟨false,11660532202409⟩,⟨false,11672993504230⟩⟩,
        ⟨⟨true,1113376142478⟩,⟨true,1111233113966⟩⟩,
        ⟨⟨false,108504890039⟩,⟨false,108805877543⟩⟩,
        ⟨⟨true,10851359225⟩,⟨true,10812319017⟩⟩, ⟨⟨false,1095708219⟩,⟨false,1100577455⟩⟩,
        ⟨⟨true,113184772⟩,⟨true,112590467⟩⟩, ⟨⟨false,11702924⟩,⟨false,11774618⟩⟩,
        ⟨⟨true,1236739⟩,⟨true,1228051⟩⟩, ⟨⟨false,129835⟩,⟨false,131017⟩⟩,
        ⟨⟨true,14055⟩,⟨true,13739⟩⟩, ⟨⟨false,1384⟩,⟨false,1601⟩⟩, ⟨⟨true,278⟩,⟨true,73⟩⟩], [
        ⟨⟨false,11715006840120⟩,⟨false,11727449187897⟩⟩,
        ⟨⟨true,1118807609173⟩,⟨true,1116661744431⟩⟩,
        ⟨⟨false,109055050306⟩,⟨false,109356798068⟩⟩,
        ⟨⟨true,10908020433⟩,⟨true,10868853827⟩⟩, ⟨⟨false,1101584847⟩,⟨false,1106472237⟩⟩,
        ⟨⟨true,113803925⟩,⟨true,113207182⟩⟩, ⟨⟨false,11768164⟩,⟨false,11840182⟩⟩,
        ⟨⟨true,1243727⟩,⟨true,1235000⟩⟩, ⟨⟨false,130576⟩,⟨false,131768⟩⟩,
        ⟨⟨true,14136⟩,⟨true,13822⟩⟩, ⟨⟨false,1396⟩,⟨false,1611⟩⟩, ⟨⟨true,278⟩,⟨true,73⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12508584369005⟩,⟨false,12521510704696⟩⟩, [
        ⟨⟨false,12453016654544⟩,⟨false,12465963651464⟩⟩,
        ⟨⟨true,1154887621845⟩,⟨true,1152665597921⟩⟩,
        ⟨⟨false,110684267387⟩,⟨false,110992316912⟩⟩,
        ⟨⟨true,10967205452⟩,⟨true,10927633086⟩⟩, ⟨⟨false,1101844323⟩,⟨false,1106750592⟩⟩,
        ⟨⟨true,113515539⟩,⟨true,112918744⟩⟩, ⟨⟨false,11720563⟩,⟨false,11792447⟩⟩,
        ⟨⟨true,1237728⟩,⟨true,1228983⟩⟩, ⟨⟨false,129863⟩,⟨false,131094⟩⟩,
        ⟨⟨true,14087⟩,⟨true,13723⟩⟩, ⟨⟨false,1368⟩,⟨false,1633⟩⟩, ⟨⟨true,310⟩,⟨true,57⟩⟩], [
        ⟨⟨false,12508584369005⟩,⟨false,12521510704696⟩⟩,
        ⟨⟨true,1160376914478⟩,⟨true,1158152064774⟩⟩,
        ⟨⟨false,111237505267⟩,⟨false,111546318857⟩⟩,
        ⟨⟨true,11024031761⟩,⟨true,10984332553⟩⟩, ⟨⟨false,1107729809⟩,⟨false,1112654266⟩⟩,
        ⟨⟨true,114135173⟩,⟨true,113535934⟩⟩, ⟨⟨false,11785828⟩,⟨false,11858037⟩⟩,
        ⟨⟨true,1244717⟩,⟨true,1235933⟩⟩, ⟨⟨false,130604⟩,⟨false,131845⟩⟩,
        ⟨⟨true,14168⟩,⟨true,13806⟩⟩, ⟨⟨false,1380⟩,⟨false,1643⟩⟩, ⟨⟨true,310⟩,⟨true,57⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12995997507268⟩,⟨false,13009148766253⟩⟩, [
        ⟨⟨false,12940073432725⟩,⟨false,12953246164493⟩⟩,
        ⟨⟨true,1173418774714⟩,⟨true,1171157126767⟩⟩,
        ⟨⟨false,111394523551⟩,⟨false,111705335480⟩⟩,
        ⟨⟨true,10994945701⟩,⟨true,10955215993⟩⟩, ⟨⟨false,1102926591⟩,⟨false,1107841108⟩⟩,
        ⟨⟨true,113558837⟩,⟨true,112961600⟩⟩, ⟨⟨false,11722254⟩,⟨false,11794203⟩⟩,
        ⟨⟨true,1237822⟩,⟨true,1229028⟩⟩, ⟨⟨false,129847⟩,⟨false,131126⟩⟩,
        ⟨⟨true,14119⟩,⟨true,13707⟩⟩, ⟨⟨false,1352⟩,⟨false,1665⟩⟩, ⟨⟨true,342⟩,⟨true,41⟩⟩], [
        ⟨⟨false,12995997507268⟩,⟨false,13009148766253⟩⟩,
        ⟨⟨true,1178921900459⟩,⟨true,1176657432778⟩⟩,
        ⟨⟨false,111948304444⟩,⟨false,112259881230⟩⟩,
        ⟨⟨true,11051793594⟩,⟨true,11011936971⟩⟩, ⟨⟨false,1108812940⟩,⟨false,1113745643⟩⟩,
        ⟨⟨true,114178509⟩,⟨true,113578825⟩⟩, ⟨⟨false,11787520⟩,⟨false,11859796⟩⟩,
        ⟨⟨true,1244811⟩,⟨true,1235978⟩⟩, ⟨⟨false,130588⟩,⟨false,131877⟩⟩,
        ⟨⟨true,14200⟩,⟨true,13790⟩⟩, ⟨⟨false,1364⟩,⟨false,1675⟩⟩, ⟨⟨true,342⟩,⟨true,41⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13292855836761⟩,⟨false,13306100046256⟩⟩, [
        ⟨⟨false,13236846398451⟩,⟨false,13250112387725⟩⟩,
        ⟨⟨true,1180433638973⟩,⟨true,1178152033864⟩⟩,
        ⟨⟨false,111564448567⟩,⟨false,111876197284⟩⟩,
        ⟨⟨true,10999220602⟩,⟨true,10959455695⟩⟩, ⟨⟨false,1103034821⟩,⟨false,1107950589⟩⟩,
        ⟨⟨true,113561716⟩,⟨true,112964398⟩⟩, ⟨⟨false,11722305⟩,⟨false,11794305⟩⟩,
        ⟨⟨true,1237854⟩,⟨true,1229012⟩⟩, ⟨⟨false,129831⟩,⟨false,131158⟩⟩,
        ⟨⟨true,14151⟩,⟨true,13691⟩⟩, ⟨⟨false,1336⟩,⟨false,1697⟩⟩, ⟨⟨true,374⟩,⟨true,25⟩⟩], [
        ⟨⟨false,13292855836761⟩,⟨false,13306100046256⟩⟩,
        ⟨⟨true,1185938892993⟩,⟨true,1183654469592⟩⟩,
        ⟨⟨false,112118283833⟩,⟨false,112430797533⟩⟩,
        ⟨⟨true,11056069922⟩,⟨true,11016178090⟩⟩, ⟨⟨false,1108921211⟩,⟨false,1113855164⟩⟩,
        ⟨⟨true,114181389⟩,⟨true,113581624⟩⟩, ⟨⟨false,11787571⟩,⟨false,11859898⟩⟩,
        ⟨⟨true,1244843⟩,⟨true,1235962⟩⟩, ⟨⟨false,130572⟩,⟨false,131909⟩⟩,
        ⟨⟨true,14232⟩,⟨true,13774⟩⟩, ⟨⟨false,1348⟩,⟨false,1707⟩⟩, ⟨⟨true,374⟩,⟨true,25⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13472141426445⟩,⟨false,13485415188129⟩⟩, [
        ⟨⟨false,13416122946118⟩,⟨false,13429418550642⟩⟩,
        ⟨⟨true,1182074311021⟩,⟨true,1179782417515⟩⟩,
        ⟨⟨false,111582362186⟩,⟨false,111894324260⟩⟩,
        ⟨⟨true,10999441189⟩,⟨true,10959672405⟩⟩, ⟨⟨false,1103037573⟩,⟨false,1107953444⟩⟩,
        ⟨⟨true,113561780⟩,⟨true,112964414⟩⟩, ⟨⟨false,11722289⟩,⟨false,11794337⟩⟩,
        ⟨⟨true,1237886⟩,⟨true,1228996⟩⟩, ⟨⟨false,129815⟩,⟨false,131190⟩⟩,
        ⟨⟨true,14183⟩,⟨true,13675⟩⟩, ⟨⟨false,1320⟩,⟨false,1729⟩⟩, ⟨⟨true,406⟩,⟨true,9⟩⟩], [
        ⟨⟨false,13472141426445⟩,⟨false,13485415188129⟩⟩,
        ⟨⟨true,1187579674370⟩,⟨true,1185284962568⟩⟩,
        ⟨⟨false,112136198850⟩,⟨false,112448925915⟩⟩,
        ⟨⟨true,11056290527⟩,⟨true,11016394819⟩⟩, ⟨⟨false,1108923963⟩,⟨false,1113858019⟩⟩,
        ⟨⟨true,114181453⟩,⟨true,113581640⟩⟩, ⟨⟨false,11787555⟩,⟨false,11859930⟩⟩,
        ⟨⟨true,1244875⟩,⟨true,1235946⟩⟩, ⟨⟨false,130556⟩,⟨false,131941⟩⟩,
        ⟨⟨true,14264⟩,⟨true,13758⟩⟩, ⟨⟨false,1332⟩,⟨false,1739⟩⟩, ⟨⟨true,406⟩,⟨true,9⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13579504640526⟩,⟨false,13592795099340⟩⟩, [
        ⟨⟨false,13523483623296⟩,⟨false,13536795951037⟩⟩,
        ⟨⟨true,1181493772315⟩,⟨true,1179195911545⟩⟩,
        ⟨⟨false,111587373628⟩,⟨false,111899408047⟩⟩,
        ⟨⟨true,10999392453⟩,⟨true,10959622634⟩⟩, ⟨⟨false,1103038063⟩,⟨false,1107953990⟩⟩,
        ⟨⟨true,113561795⟩,⟨true,112964381⟩⟩, ⟨⟨false,11722273⟩,⟨false,11794369⟩⟩,
        ⟨⟨true,1237903⟩,⟨true,1228965⟩⟩, ⟨⟨false,129799⟩,⟨false,131222⟩⟩,
        ⟨⟨true,14200⟩,⟨true,13644⟩⟩, ⟨⟨false,1304⟩,⟨false,1761⟩⟩, ⟨⟨true,423⟩,⟨false,22⟩⟩], [
        ⟨⟨false,13579504640526⟩,⟨false,13592795099340⟩⟩,
        ⟨⟨true,1186999110922⟩,⟨true,1184698432087⟩⟩,
        ⟨⟨false,112141210545⟩,⟨false,112454009966⟩⟩,
        ⟨⟨true,11056241787⟩,⟨true,11016345046⟩⟩, ⟨⟨false,1108924453⟩,⟨false,1113858565⟩⟩,
        ⟨⟨true,114181468⟩,⟨true,113581607⟩⟩, ⟨⟨false,11787539⟩,⟨false,11859962⟩⟩,
        ⟨⟨true,1244892⟩,⟨true,1235915⟩⟩, ⟨⟨false,130540⟩,⟨false,131973⟩⟩,
        ⟨⟨true,14281⟩,⟨true,13727⟩⟩, ⟨⟨false,1316⟩,⟨false,1771⟩⟩, ⟨⟨true,423⟩,⟨false,22⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13643253643553⟩,⟨false,13656564102846⟩⟩, [
        ⟨⟨false,13587219188824⟩,⟨false,13600551585035⟩⟩,
        ⟨⟨true,1180216365370⟩,⟨true,1177914511247⟩⟩,
        ⟨⟨false,111614102654⟩,⟨false,111926286482⟩⟩,
        ⟨⟨true,10998810858⟩,⟨true,10959036196⟩⟩, ⟨⟨false,1103051143⟩,⟨false,1107967251⟩⟩,
        ⟨⟨true,113561514⟩,⟨true,112964049⟩⟩, ⟨⟨false,11722259⟩,⟨false,11794403⟩⟩,
        ⟨⟨true,1237919⟩,⟨true,1228933⟩⟩, ⟨⟨false,129783⟩,⟨false,131254⟩⟩,
        ⟨⟨true,14216⟩,⟨true,13612⟩⟩, ⟨⟨false,1288⟩,⟨false,1793⟩⟩, ⟨⟨true,439⟩,⟨false,54⟩⟩], [
        ⟨⟨false,13643253643553⟩,⟨false,13656564102846⟩⟩,
        ⟨⟨true,1185721411546⟩,⟨true,1183416740135⟩⟩,
        ⟨⟨false,112167946162⟩,⟨false,112480894982⟩⟩,
        ⟨⟨true,11055660038⟩,⟨true,11015758457⟩⟩, ⟨⟨false,1108937536⟩,⟨false,1113871830⟩⟩,
        ⟨⟨true,114181187⟩,⟨true,113581275⟩⟩, ⟨⟨false,11787525⟩,⟨false,11859996⟩⟩,
        ⟨⟨true,1244908⟩,⟨true,1235883⟩⟩, ⟨⟨false,130524⟩,⟨false,132005⟩⟩,
        ⟨⟨true,14297⟩,⟨true,13695⟩⟩, ⟨⟨false,1300⟩,⟨false,1803⟩⟩, ⟨⟨true,439⟩,⟨false,54⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13680788475143⟩,⟨false,13694116816515⟩⟩, [
        ⟨⟨false,13624730944191⟩,⟨false,13638081292175⟩⟩,
        ⟨⟨true,1178912621060⟩,⟨true,1176607977685⟩⟩,
        ⟨⟨false,111660082425⟩,⟨false,111972442333⟩⟩,
        ⟨⟨true,10997165788⟩,⟨true,10957382198⟩⟩, ⟨⟨false,1103110797⟩,⟨false,1108027366⟩⟩,
        ⟨⟨true,113559344⟩,⟨true,112961815⟩⟩, ⟨⟨false,11722316⟩,⟨false,11794508⟩⟩,
        ⟨⟨true,1237935⟩,⟨true,1228901⟩⟩, ⟨⟨false,129767⟩,⟨false,131286⟩⟩,
        ⟨⟨true,14232⟩,⟨true,13580⟩⟩, ⟨⟨false,1272⟩,⟨false,1825⟩⟩, ⟨⟨true,455⟩,⟨false,86⟩⟩], [
        ⟨⟨false,13680788475143⟩,⟨false,13694116816515⟩⟩,
        ⟨⟨true,1184416841673⟩,⟨true,1182109382055⟩⟩,
        ⟨⟨false,112213955883⟩,⟨false,112527080785⟩⟩,
        ⟨⟨true,11054013869⟩,⟨true,11014103356⟩⟩, ⟨⟨false,1108997232⟩,⟨false,1113931985⟩⟩,
        ⟨⟨true,114179016⟩,⟨true,113579036⟩⟩, ⟨⟨false,11787582⟩,⟨false,11860101⟩⟩,
        ⟨⟨true,1244924⟩,⟨true,1235851⟩⟩, ⟨⟨false,130508⟩,⟨false,132037⟩⟩,
        ⟨⟨true,14313⟩,⟨true,13663⟩⟩, ⟨⟨false,1284⟩,⟨false,1835⟩⟩, ⟨⟨true,455⟩,⟨false,86⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13702703336444⟩,⟨false,13716045781069⟩⟩, [
        ⟨⟨false,13646618657179⟩,⟨false,13659983163057⟩⟩,
        ⟨⟨true,1177828155689⟩,⟨true,1175521521866⟩⟩,
        ⟨⟨false,111714204887⟩,⟨false,112026734804⟩⟩,
        ⟨⟨true,10994444934⟩,⟨true,10954649390⟩⟩, ⟨⟨false,1103248546⟩,⟨false,1108165928⟩⟩,
        ⟨⟨true,113552345⟩,⟨true,112954718⟩⟩, ⟨⟨false,11722654⟩,⟨false,11794896⟩⟩,
        ⟨⟨true,1237941⟩,⟨true,1228859⟩⟩, ⟨⟨false,129751⟩,⟨false,131318⟩⟩,
        ⟨⟨true,14248⟩,⟨true,13548⟩⟩, ⟨⟨false,1256⟩,⟨false,1857⟩⟩, ⟨⟨true,471⟩,⟨false,118⟩⟩], [
        ⟨⟨false,13702703336444⟩,⟨false,13716045781069⟩⟩,
        ⟨⟨true,1183331011553⟩,⟨true,1181021562397⟩⟩,
        ⟨⟨false,112268147448⟩,⟨false,112581442398⟩⟩,
        ⟨⟨true,11051289491⟩,⟨true,11011367021⟩⟩, ⟨⟨false,1109135163⟩,⟨false,1114070726⟩⟩,
        ⟨⟨true,114172006⟩,⟨true,113571929⟩⟩, ⟨⟨false,11787921⟩,⟨false,11860489⟩⟩,
        ⟨⟨true,1244930⟩,⟨true,1235809⟩⟩, ⟨⟨false,130492⟩,⟨false,132069⟩⟩,
        ⟨⟨true,14329⟩,⟨true,13631⟩⟩, ⟨⟨false,1268⟩,⟨false,1867⟩⟩, ⟨⟨true,471⟩,⟨false,118⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13715391131653⟩,⟨false,13728743918656⟩⟩, [
        ⟨⟨false,13659279987981⟩,⟨false,13672654872434⟩⟩,
        ⟨⟨true,1177012585414⟩,⟨true,1174704504007⟩⟩,
        ⟨⟨false,111766966771⟩,⟨false,112079646006⟩⟩,
        ⟨⟨true,10991016641⟩,⟨true,10951207789⟩⟩, ⟨⟨false,1103472262⟩,⟨false,1108390774⟩⟩,
        ⟨⟨true,113537706⟩,⟨true,112939944⟩⟩, ⟨⟨false,11723595⟩,⟨false,11795893⟩⟩,
        ⟨⟨true,1237901⟩,⟨true,1228770⟩⟩, ⟨⟨false,129735⟩,⟨false,131350⟩⟩,
        ⟨⟨true,14264⟩,⟨true,13516⟩⟩, ⟨⟨false,1240⟩,⟨false,1889⟩⟩, ⟨⟨true,487⟩,⟨false,150⟩⟩], [
        ⟨⟨false,13715391131653⟩,⟨false,13728743918656⟩⟩,
        ⟨⟨true,1182513721671⟩,⟨true,1180202825528⟩⟩,
        ⟨⟨false,112321021552⟩,⟨false,112634465905⟩⟩,
        ⟨⟨true,11047853841⟩,⟨true,11007918054⟩⟩, ⟨⟨false,1109359364⟩,⟨false,1114296056⟩⟩,
        ⟨⟨true,114157332⟩,⟨true,113557122⟩⟩, ⟨⟨false,11788865⟩,⟨false,11861486⟩⟩,
        ⟨⟨true,1244889⟩,⟨true,1235720⟩⟩, ⟨⟨false,130476⟩,⟨false,132101⟩⟩,
        ⟨⟨true,14345⟩,⟨true,13599⟩⟩, ⟨⟨false,1252⟩,⟨false,1899⟩⟩, ⟨⟨true,487⟩,⟨false,150⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13722675246284⟩,⟨false,13736035253341⟩⟩, [
        ⟨⟨false,13666541094830⟩,⟨false,13679923219775⟩⟩,
        ⟨⟨true,1176436361587⟩,⟨true,1174127230944⟩⟩,
        ⟨⟨false,111812826628⟩,⟨false,112125629482⟩⟩,
        ⟨⟨true,10987356222⟩,⟨true,10947534135⟩⟩, ⟨⟨false,1103765271⟩,⟨false,1108685131⟩⟩,
        ⟨⟨true,113514205⟩,⟨true,112916269⟩⟩, ⟨⟨false,11725464⟩,⟨false,11797823⟩⟩,
        ⟨⟨true,1237771⟩,⟨true,1228591⟩⟩, ⟨⟨false,129722⟩,⟨false,131385⟩⟩,
        ⟨⟨true,14280⟩,⟨true,13484⟩⟩, ⟨⟨false,1224⟩,⟨false,1921⟩⟩, ⟨⟨true,503⟩,⟨false,182⟩⟩], [
        ⟨⟨false,13722675246284⟩,⟨false,13736035253341⟩⟩,
        ⟨⟨true,1181935661357⟩,⟨true,1179623716018⟩⟩,
        ⟨⟨false,112367028418⟩,⟨false,112680596529⟩⟩,
        ⟨⟨true,11044181619⟩,⟨true,11004232578⟩⟩, ⟨⟨false,1109653322⟩,⟨false,1114591365⟩⟩,
        ⟨⟨true,114133755⟩,⟨true,113533371⟩⟩, ⟨⟨false,11790742⟩,⟨false,11863421⟩⟩,
        ⟨⟨true,1244759⟩,⟨true,1235541⟩⟩, ⟨⟨false,130463⟩,⟨false,132136⟩⟩,
        ⟨⟨true,14361⟩,⟨true,13567⟩⟩, ⟨⟨false,1236⟩,⟨false,1931⟩⟩, ⟨⟨true,503⟩,⟨false,182⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13726822022129⟩,⟨false,13740186888099⟩⟩, [
        ⟨⟨false,13670669376623⟩,⟨false,13684056369796⟩⟩,
        ⟨⟨true,1176046749071⟩,⟨true,1173736872066⟩⟩,
        ⟨⟨false,111849673039⟩,⟨false,112162574309⟩⟩,
        ⟨⟨true,10983864432⟩,⟨true,10944030141⟩⟩, ⟨⟨false,1104096855⟩,⟨false,1109018170⟩⟩,
        ⟨⟨true,113482672⟩,⟨true,112884531⟩⟩, ⟨⟨false,11728449⟩,⟨false,11800872⟩⟩,
        ⟨⟨true,1237508⟩,⟨true,1228278⟩⟩, ⟨⟨false,129726⟩,⟨false,131437⟩⟩,
        ⟨⟨true,14296⟩,⟨true,13452⟩⟩, ⟨⟨false,1208⟩,⟨false,1953⟩⟩, ⟨⟨true,519⟩,⟨false,214⟩⟩], [
        ⟨⟨false,13726822022129⟩,⟨false,13740186888099⟩⟩,
        ⟨⟨true,1181544296164⟩,⟨true,1179231604013⟩⟩,
        ⟨⟨false,112404041272⟩,⟨false,112717707982⟩⟩,
        ⟨⟨true,11040673988⟩,⟨true,11000712717⟩⟩, ⟨⟨false,1109986414⟩,⟨false,1114925916⟩⟩,
        ⟨⟨true,114102078⟩,⟨true,113501487⟩⟩, ⟨⟨false,11793742⟩,⟨false,11866485⟩⟩,
        ⟨⟨true,1244494⟩,⟨true,1235227⟩⟩, ⟨⟨false,130467⟩,⟨false,132188⟩⟩,
        ⟨⟨true,14377⟩,⟨true,13535⟩⟩, ⟨⟨false,1220⟩,⟨false,1963⟩⟩, ⟨⟨true,519⟩,⟨false,214⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13729162947258⟩,⟨false,13742530989236⟩⟩, [
        ⟨⟨false,13672996275074⟩,⟨false,13686386446647⟩⟩,
        ⟨⟨true,1175792023159⟩,⟨true,1173481626538⟩⟩,
        ⟨⟨false,111877601274⟩,⟨false,112190578711⟩⟩,
        ⟨⟨true,10980797642⟩,⟨true,10940952741⟩⟩, ⟨⟨false,1104434130⟩,⟨false,1109356893⟩⟩,
        ⟨⟨true,113445540⟩,⟨true,112847170⟩⟩, ⟨⟨false,11732523⟩,⟨false,11805019⟩⟩,
        ⟨⟨true,1237080⟩,⟨true,1227798⟩⟩, ⟨⟨false,129751⟩,⟨false,131510⟩⟩,
        ⟨⟨true,14312⟩,⟨true,13420⟩⟩, ⟨⟨false,1192⟩,⟨false,1985⟩⟩, ⟨⟨true,535⟩,⟨false,246⟩⟩], [
        ⟨⟨false,13729162947258⟩,⟨false,13742530989236⟩⟩,
        ⟨⟨true,1181288029951⟩,⟨true,1178974817369⟩⟩,
        ⟨⟨false,112432138918⟩,⟨false,112745882004⟩⟩,
        ⟨⟨true,11037588537⟩,⟨true,10997616619⟩⟩, ⟨⟨false,1110325748⟩,⟨false,1115266703⟩⟩,
        ⟨⟨true,114064721⟩,⟨true,113463899⟩⟩, ⟨⟨false,11797844⟩,⟨false,11870656⟩⟩,
        ⟨⟨true,1244062⟩,⟨true,1234745⟩⟩, ⟨⟨false,130492⟩,⟨false,132262⟩⟩,
        ⟨⟨true,14393⟩,⟨true,13503⟩⟩, ⟨⟨false,1204⟩,⟨false,1995⟩⟩, ⟨⟨true,535⟩,⟨false,246⟩⟩,
        ⟨⟨true,252⟩,⟨false,522⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,579207018204⟩,⟨false,589024086309⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,579207018204⟩,⟨false,589024086309⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z85B1
