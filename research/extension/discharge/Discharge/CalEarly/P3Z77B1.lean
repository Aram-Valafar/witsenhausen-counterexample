import Discharge.CalEarly.P3Z77D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z77B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z77D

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

private def midA : Iv := ⟨⟨false,22650227200707⟩,⟨false,22652265471339⟩⟩
private def halfA : Iv := ⟨⟨false,4014017933226⟩,⟨false,4014081168343⟩⟩
private def midB : Iv := ⟨⟨false,30718150181174⟩,⟨false,30719200934049⟩⟩
private def halfB : Iv := ⟨⟨false,4052854294367⟩,⟨false,4053905047242⟩⟩
private def midDiff : Iv := ⟨⟨true,8067922980470⟩,⟨true,8066935462709⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139808106837⟩,⟨true,4139752637428⟩⟩,
    ⟨⟨false,132032238925⟩,⟨false,132033163157⟩⟩, ⟨⟨false,1178202439⟩,⟨false,1178293288⟩⟩,
    ⟨⟨true,13615247⟩,⟨true,13615118⟩⟩, ⟨⟨true,1046343⟩,⟨true,1046251⟩⟩,
    ⟨⟨false,10906⟩,⟨false,10910⟩⟩, ⟨⟨false,1359⟩,⟨false,1363⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139754048662⟩,⟨false,4139806731466⟩⟩,
    ⟨⟨false,128688052822⟩,⟨false,128724059104⟩⟩, ⟨⟨false,1397942708⟩,⟨false,1398612278⟩⟩,
    ⟨⟨true,11368733⟩,⟨true,11356161⟩⟩, ⟨⟨true,1200888⟩,⟨true,1199622⟩⟩,
    ⟨⟨false,4298⟩,⟨false,4322⟩⟩, ⟨⟨false,1757⟩,⟨false,1765⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1831401725273⟩,⟨false,1832004206172⟩⟩, [
        ⟨⟨false,1819898503606⟩,⟨false,1820506961571⟩⟩,
        ⟨⟨true,204229568763⟩,⟨true,204062446742⟩⟩,
        ⟨⟨false,22912667608⟩,⟨false,22942769465⟩⟩, ⟨⟨true,2580887710⟩,⟨true,2576202078⟩⟩,
        ⟨⟨false,290048106⟩,⟨false,290725165⟩⟩, ⟨⟨true,32792904⟩,⟨true,32699348⟩⟩,
        ⟨⟨false,3691290⟩,⟨false,3703859⟩⟩, ⟨⟨true,418898⟩,⟨true,417224⟩⟩,
        ⟨⟨false,47206⟩,⟨false,47450⟩⟩, ⟨⟨true,5402⟩,⟨true,5329⟩⟩,
        ⟨⟨false,583⟩,⟨false,635⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1831401725273⟩,⟨false,1832004206172⟩⟩,
        ⟨⟨true,205522933567⟩,⟨true,205355829905⟩⟩,
        ⟨⟨false,23058287531⟩,⟨false,23088462387⟩⟩, ⟨⟨true,2597321559⟩,⟨true,2592619069⟩⟩,
        ⟨⟨false,291901374⟩,⟨false,292581328⟩⟩, ⟨⟨true,33002826⟩,⟨true,32908832⟩⟩,
        ⟨⟨false,3714998⟩,⟨false,3727634⟩⟩, ⟨⟨true,421594⟩,⟨true,419907⟩⟩,
        ⟨⟨false,47511⟩,⟨false,47756⟩⟩, ⟨⟨true,5436⟩,⟨true,5363⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,95⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3164599473129⟩,⟨false,3165589871276⟩⟩, [
        ⟨⟨false,3146742162485⟩,⟨false,3147742841686⟩⟩,
        ⟨⟨true,333850096158⟩,⟨true,333572648487⟩⟩,
        ⟨⟨false,35577015028⟩,⟨false,35625117899⟩⟩, ⟨⟨true,3824020713⟩,⟨true,3816848417⟩⟩,
        ⟨⟨false,411803898⟩,⟨false,412797646⟩⟩, ⟨⟨true,44801418⟩,⟨true,44669398⟩⟩,
        ⟨⟨false,4870117⟩,⟨false,4887239⟩⟩, ⟨⟨true,535728⟩,⟨true,533498⟩⟩,
        ⟨⟨false,58675⟩,⟨false,59021⟩⟩, ⟨⟨true,6570⟩,⟨true,6442⟩⟩,
        ⟨⟨false,672⟩,⟨false,772⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3164599473129⟩,⟨false,3165589871276⟩⟩,
        ⟨⟨true,335765877520⟩,⟨true,335488506435⟩⟩,
        ⟨⟨false,35783724482⟩,⟨false,35831931099⟩⟩, ⟨⟨true,3846467134⟩,⟨true,3839271292⟩⟩,
        ⟨⟨false,414248644⟩,⟨false,415246317⟩⟩, ⟨⟨true,45069828⟩,⟨true,44937235⟩⟩,
        ⟨⟨false,4899592⟩,⟨false,4916796⟩⟩, ⟨⟨true,538999⟩,⟨true,536753⟩⟩,
        ⟨⟨false,59038⟩,⟨false,59385⟩⟩, ⟨⟨true,6609⟩,⟨true,6482⟩⟩,
        ⟨⟨false,675⟩,⟨false,778⟩⟩, ⟨⟨true,131⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4127076388167⟩,⟨false,4128310302155⟩⟩, [
        ⟨⟨false,4105895595362⟩,⟨false,4107142705102⟩⟩,
        ⟨⟨true,413548687607⟩,⟨true,413198732118⟩⟩,
        ⟨⟨false,42204228320⟩,⟨false,42262817240⟩⟩, ⟨⟨true,4378244892⟩,⟨true,4369816176⟩⟩,
        ⟨⟨false,458057308⟩,⟨false,459188936⟩⟩, ⟨⟨true,48694124⟩,⟨true,48547688⟩⟩,
        ⟨⟨false,5196064⟩,⟨false,5214673⟩⟩, ⟨⟨true,563348⟩,⟨true,560941⟩⟩,
        ⟨⟨false,60968⟩,⟨false,61375⟩⟩, ⟨⟨true,6793⟩,⟨true,6614⟩⟩,
        ⟨⟨false,664⟩,⟨false,813⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4127076388167⟩,⟨false,4128310302155⟩⟩,
        ⟨⟨true,415741727413⟩,⟨true,415391899828⟩⟩,
        ⟨⟨false,42434133733⟩,⟨false,42492838561⟩⟩, ⟨⟨true,4402638724⟩,⟨true,4394184027⟩⟩,
        ⟨⟨false,460665530⟩,⟨false,461801408⟩⟩, ⟨⟨true,48976338⟩,⟨true,48829300⟩⟩,
        ⟨⟨false,5226704⟩,⟨false,5245397⟩⟩, ⟨⟨true,566717⟩,⟨true,564295⟩⟩,
        ⟨⟨false,61344⟩,⟨false,61748⟩⟩, ⟨⟨true,6833⟩,⟨true,6654⟩⟩,
        ⟨⟨false,667⟩,⟨false,819⟩⟩, ⟨⟨true,163⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4816158331143⟩,⟨false,4817540465669⟩⟩, [
        ⟨⟨false,4793360963890⟩,⟨false,4794758146159⟩⟩,
        ⟨⟨true,460589128271⟩,⟨true,460191598576⟩⟩,
        ⟨⟨false,45428724140⟩,⟨false,45493220772⟩⟩, ⟨⟨true,4600919664⟩,⟨true,4591896230⟩⟩,
        ⟨⟨false,473408339⟩,⟨false,474594489⟩⟩, ⟨⟨true,49763763⟩,⟨true,49612562⟩⟩,
        ⟨⟨false,5270168⟩,⟨false,5289211⟩⟩, ⟨⟨true,568580⟩,⟨true,566097⟩⟩,
        ⟨⟨false,61307⟩,⟨false,61764⟩⟩, ⟨⟨true,6842⟩,⟨true,6615⟩⟩,
        ⟨⟨false,648⟩,⟨false,845⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4816158331143⟩,⟨false,4817540465669⟩⟩,
        ⟨⟨true,462893473791⟩,⟨true,462496104864⟩⟩,
        ⟨⟨false,45666325757⟩,⟨false,45730942758⟩⟩, ⟨⟨true,4625848169⟩,⟨true,4616797961⟩⟩,
        ⟨⟨false,476053723⟩,⟨false,477244213⟩⟩, ⟨⟨true,50048585⟩,⟨true,49896767⟩⟩,
        ⟨⟨false,5300992⟩,⟨false,5320121⟩⟩, ⟨⟨true,571961⟩,⟨true,569461⟩⟩,
        ⟨⟨false,61685⟩,⟨false,62139⟩⟩, ⟨⟨true,6882⟩,⟨true,6655⟩⟩,
        ⟨⟨false,651⟩,⟨false,851⟩⟩, ⟨⟨true,195⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5305414391759⟩,⟨false,5306883239396⟩⟩, [
        ⟨⟨false,5281908282834⟩,⟨false,5283393267079⟩⟩,
        ⟨⟨true,486819728762⟩,⟨true,486390965624⟩⟩,
        ⟨⟨false,46842481999⟩,⟨false,46910150990⟩⟩, ⟨⟨true,4677926549⟩,⟨true,4668647098⟩⟩,
        ⟨⟨false,477599388⟩,⟨false,478804289⟩⟩, ⟨⟨true,49995217⟩,⟨true,49842686⟩⟩,
        ⟨⟨false,5282856⟩,⟨false,5302020⟩⟩, ⟨⟨true,569313⟩,⟨true,566779⟩⟩,
        ⟨⟨false,61322⟩,⟨false,61827⟩⟩, ⟨⟨true,6874⟩,⟨true,6599⟩⟩,
        ⟨⟨false,632⟩,⟨false,877⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5305414391759⟩,⟨false,5306883239396⟩⟩,
        ⟨⟨true,489162534218⟩,⟨true,488733948503⟩⟩,
        ⟨⟨false,47082184676⟩,⟨false,47149975523⟩⟩, ⟨⟨true,4702970646⟩,⟨true,4693664205⟩⟩,
        ⟨⟨false,480251141⟩,⟨false,481460402⟩⟩, ⟨⟨true,50280397⟩,⟨true,50127244⟩⟩,
        ⟨⟨false,5313701⟩,⟨false,5332950⟩⟩, ⟨⟨true,572695⟩,⟨true,570143⟩⟩,
        ⟨⟨false,61700⟩,⟨false,62202⟩⟩, ⟨⟨true,6914⟩,⟨true,6639⟩⟩,
        ⟨⟨false,635⟩,⟨false,883⟩⟩, ⟨⟨true,227⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5649912113950⟩,⟨false,5651428990668⟩⟩, [
        ⟨⟨false,5626142609729⟩,⟨false,5627676196950⟩⟩,
        ⟨⟨true,500206438247⟩,⟨true,499757095261⟩⟩,
        ⟨⟨false,47367699462⟩,⟨false,47436946434⟩⟩, ⟨⟨true,4698895084⟩,⟨true,4689520935⟩⟩,
        ⟨⟨false,478437862⟩,⟨false,479647936⟩⟩, ⟨⟨true,50029516⟩,⟨true,49876688⟩⟩,
        ⟨⟨false,5284226⟩,⟨false,5303449⟩⟩, ⟨⟨true,569396⟩,⟨true,566812⟩⟩,
        ⟨⟨false,61306⟩,⟨false,61859⟩⟩, ⟨⟨true,6906⟩,⟨true,6583⟩⟩,
        ⟨⟨false,616⟩,⟨false,909⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5649912113950⟩,⟨false,5651428990668⟩⟩,
        ⟨⟨true,502559705350⟩,⟨true,502110546181⟩⟩,
        ⟨⟨false,47607822627⟩,⟨false,47677191883⟩⟩, ⟨⟨true,4723956291⟩,⟨true,4714555100⟩⟩,
        ⟨⟨false,481090315⟩,⟨false,482304750⟩⟩, ⟨⟨true,50314723⟩,⟨true,50161275⟩⟩,
        ⟨⟨false,5315072⟩,⟨false,5334380⟩⟩, ⟨⟨true,572778⟩,⟨true,570176⟩⟩,
        ⟨⟨false,61684⟩,⟨false,62234⟩⟩, ⟨⟨true,6946⟩,⟨true,6623⟩⟩,
        ⟨⟨false,619⟩,⟨false,915⟩⟩, ⟨⟨true,259⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5890470937137⟩,⟨false,5892012266125⟩⟩, [
        ⟨⟨false,5866629892904⟩,⟨false,5868188180992⟩⟩,
        ⟨⟨true,505982559252⟩,⟨true,505519564362⟩⟩,
        ⟨⟨false,47510168541⟩,⟨false,47580092851⟩⟩, ⟨⟨true,4702543161⟩,⟨true,4693142696⟩⟩,
        ⟨⟨false,478532158⟩,⟨false,479743203⟩⟩, ⟨⟨true,50032077⟩,⟨true,49879175⟩⟩,
        ⟨⟨false,5284269⟩,⟨false,5303541⟩⟩, ⟨⟨true,569428⟩,⟨true,566796⟩⟩,
        ⟨⟨false,61290⟩,⟨false,61891⟩⟩, ⟨⟨true,6938⟩,⟨true,6567⟩⟩,
        ⟨⟨false,600⟩,⟨false,941⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5890470937137⟩,⟨false,5892012266125⟩⟩,
        ⟨⟨true,508337643388⟩,⟨true,507874833780⟩⟩,
        ⟨⟨false,47750339056⟩,⟨false,47820385751⟩⟩, ⟨⟨true,4727605631⟩,⟨true,4718178117⟩⟩,
        ⟨⟨false,481184647⟩,⟨false,482400050⟩⟩, ⟨⟨true,50317285⟩,⟨true,50163762⟩⟩,
        ⟨⟨false,5315115⟩,⟨false,5334472⟩⟩, ⟨⟨true,572810⟩,⟨true,570160⟩⟩,
        ⟨⟨false,61668⟩,⟨false,62266⟩⟩, ⟨⟨true,6978⟩,⟨true,6607⟩⟩,
        ⟨⟨false,603⟩,⟨false,947⟩⟩, ⟨⟨true,291⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6057057904012⟩,⟨false,6058609882050⟩⟩, [
        ⟨⟨false,6033208461824⟩,⟨false,6034777457812⟩⟩,
        ⟨⟨true,507495364910⟩,⟨true,507023227073⟩⟩,
        ⟨⟨false,47526809881⟩,⟨false,47596924342⟩⟩, ⟨⟨true,4702750492⟩,⟨true,4693346535⟩⟩,
        ⟨⟨false,478534786⟩,⟨false,479745929⟩⟩, ⟨⟨true,50032141⟩,⟨true,49879190⟩⟩,
        ⟨⟨false,5284253⟩,⟨false,5303573⟩⟩, ⟨⟨true,569460⟩,⟨true,566780⟩⟩,
        ⟨⟨false,61274⟩,⟨false,61923⟩⟩, ⟨⟨true,6970⟩,⟨true,6551⟩⟩,
        ⟨⟨false,584⟩,⟨false,973⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6057057904012⟩,⟨false,6058609882050⟩⟩,
        ⟨⟨true,509850551836⟩,⟨true,509378599290⟩⟩,
        ⟨⟨false,47766981730⟩,⟨false,47837218584⟩⟩, ⟨⟨true,4727812981⟩,⟨true,4718381976⟩⟩,
        ⟨⟨false,481187275⟩,⟨false,482402776⟩⟩, ⟨⟨true,50317349⟩,⟨true,50163777⟩⟩,
        ⟨⟨false,5315099⟩,⟨false,5334504⟩⟩, ⟨⟨true,572842⟩,⟨true,570144⟩⟩,
        ⟨⟨false,61652⟩,⟨false,62298⟩⟩, ⟨⟨true,7010⟩,⟨true,6591⟩⟩,
        ⟨⟨false,587⟩,⟨false,979⟩⟩, ⟨⟨true,323⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6171460912156⟩,⟨false,6173020161188⟩⟩, [
        ⟨⟨false,6147608364095⟩,⟨false,6149184660407⟩⟩,
        ⟨⟨true,506817949562⟩,⟨true,506339605017⟩⟩,
        ⟨⟨false,47532950661⟩,⟨false,47603148089⟩⟩, ⟨⟨true,4702687719⟩,⟨true,4693282508⟩⟩,
        ⟨⟨false,478535455⟩,⟨false,479746660⟩⟩, ⟨⟨true,50032154⟩,⟨true,49879155⟩⟩,
        ⟨⟨false,5284237⟩,⟨false,5303605⟩⟩, ⟨⟨true,569477⟩,⟨true,566749⟩⟩,
        ⟨⟨false,61258⟩,⟨false,61955⟩⟩, ⟨⟨true,6987⟩,⟨true,6520⟩⟩,
        ⟨⟨false,568⟩,⟨false,1005⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6171460912156⟩,⟨false,6173020161188⟩⟩,
        ⟨⟨true,509173104649⟩,⟨true,508694945674⟩⟩,
        ⟨⟨false,47773122859⟩,⟨false,47843442684⟩⟩, ⟨⟨true,4727750205⟩,⟨true,4718317944⟩⟩,
        ⟨⟨false,481187944⟩,⟨false,482403507⟩⟩, ⟨⟨true,50317362⟩,⟨true,50163742⟩⟩,
        ⟨⟨false,5315083⟩,⟨false,5334536⟩⟩, ⟨⟨true,572859⟩,⟨true,570113⟩⟩,
        ⟨⟨false,61636⟩,⟨false,62330⟩⟩, ⟨⟨true,7027⟩,⟨true,6560⟩⟩,
        ⟨⟨false,571⟩,⟨false,1011⟩⟩, ⟨⟨true,340⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6249373825783⟩,⟨false,6250941307919⟩⟩, [
        ⟨⟨false,6225503296097⟩,⟨false,6227087907373⟩⟩,
        ⟨⟨true,505182840063⟩,⟨true,504700218995⟩⟩,
        ⟨⟨false,47568741846⟩,⟨false,47639110087⟩⟩, ⟨⟨true,4701874177⟩,⟨true,4692463016⟩⟩,
        ⟨⟨false,478554554⟩,⟨false,479765973⟩⟩, ⟨⟨true,50031714⟩,⟨true,49878664⟩⟩,
        ⟨⟨false,5284227⟩,⟨false,5303643⟩⟩, ⟨⟨true,569493⟩,⟨true,566717⟩⟩,
        ⟨⟨false,61242⟩,⟨false,61987⟩⟩, ⟨⟨true,7003⟩,⟨true,6488⟩⟩,
        ⟨⟨false,552⟩,⟨false,1037⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6249373825783⟩,⟨false,6250941307919⟩⟩,
        ⟨⟨true,507537586299⟩,⟨true,507055151878⟩⟩,
        ⟨⟨false,47808923649⟩,⟨false,47879414287⟩⟩, ⟨⟨true,4726936431⟩,⟨true,4717498220⟩⟩,
        ⟨⟨false,481207050⟩,⟨false,482422828⟩⟩, ⟨⟨true,50316922⟩,⟨true,50163250⟩⟩,
        ⟨⟨false,5315073⟩,⟨false,5334574⟩⟩, ⟨⟨true,572875⟩,⟨true,570081⟩⟩,
        ⟨⟨false,61620⟩,⟨false,62362⟩⟩, ⟨⟨true,7043⟩,⟨true,6528⟩⟩,
        ⟨⟨false,555⟩,⟨false,1043⟩⟩, ⟨⟨true,356⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6301995684223⟩,⟨false,6303570959437⟩⟩, [
        ⟨⟨false,6278090226870⟩,⟨false,6279682726347⟩⟩,
        ⟨⟨true,503283018803⟩,⟨true,502797414986⟩⟩,
        ⟨⟨false,47638375336⟩,⟨false,47708948144⟩⟩, ⟨⟨true,4699285849⟩,⟨true,4689863531⟩⟩,
        ⟨⟨false,478652041⟩,⟨false,479864065⟩⟩, ⟨⟨true,50028017⟩,⟨true,49874893⟩⟩,
        ⟨⟨false,5284347⟩,⟨false,5303812⟩⟩, ⟨⟨true,569509⟩,⟨true,566685⟩⟩,
        ⟨⟨false,61226⟩,⟨false,62019⟩⟩, ⟨⟨true,7019⟩,⟨true,6456⟩⟩,
        ⟨⟨false,536⟩,⟨false,1069⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6301995684223⟩,⟨false,6303570959437⟩⟩,
        ⟨⟨true,505636466751⟩,⟨true,505151051326⟩⟩,
        ⟨⟨false,47878606055⟩,⟨false,47949301251⟩⟩, ⟨⟨true,4724346239⟩,⟨true,4714896867⟩⟩,
        ⟨⟨false,481304609⟩,⟨false,482520994⟩⟩, ⟨⟨true,50313221⟩,⟨true,50159477⟩⟩,
        ⟨⟨false,5315194⟩,⟨false,5334743⟩⟩, ⟨⟨true,572891⟩,⟨true,570049⟩⟩,
        ⟨⟨false,61604⟩,⟨false,62394⟩⟩, ⟨⟨true,7059⟩,⟨true,6496⟩⟩,
        ⟨⟨false,539⟩,⟨false,1075⟩⟩, ⟨⟨true,372⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6337241506941⟩,⟨false,6338823508201⟩⟩, [
        ⟨⟨false,6313289218924⟩,⟨false,6314888532238⟩⟩,
        ⟨⟨true,501476293184⟩,⟨true,500988586953⟩⟩,
        ⟨⟨false,47731783759⟩,⟨false,47802558962⟩⟩, ⟨⟨true,4694421761⟩,⟨true,4684984300⟩⟩,
        ⟨⟨false,478907099⟩,⟨false,480120198⟩⟩, ⟨⟨true,50014571⟩,⟨true,49861335⟩⟩,
        ⟨⟨false,5285041⟩,⟨false,5304557⟩⟩, ⟨⟨true,569494⟩,⟨true,566622⟩⟩,
        ⟨⟨false,61210⟩,⟨false,62051⟩⟩, ⟨⟨true,7035⟩,⟨true,6424⟩⟩,
        ⟨⟨false,520⟩,⟨false,1101⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6337241506941⟩,⟨false,6338823508201⟩⟩,
        ⟨⟨true,503827302603⟩,⟨true,503339786790⟩⟩,
        ⟨⟨false,47972142363⟩,⟨false,48043039957⟩⟩, ⟨⟨true,4719475396⟩,⟨true,4710010875⟩⟩,
        ⟨⟨false,481560025⟩,⟨false,482777486⟩⟩, ⟨⟨true,50299759⟩,⟨true,50145898⟩⟩,
        ⟨⟨false,5315889⟩,⟨false,5335488⟩⟩, ⟨⟨true,572876⟩,⟨true,569986⟩⟩,
        ⟨⟨false,61588⟩,⟨false,62426⟩⟩, ⟨⟨true,7075⟩,⟨true,6464⟩⟩,
        ⟨⟨false,523⟩,⟨false,1107⟩⟩, ⟨⟨true,388⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6360653255776⟩,⟨false,6362240732570⟩⟩, [
        ⟨⟨false,6336648804523⟩,⟨false,6338253665233⟩⟩,
        ⟨⟨true,499920650790⟩,⟨true,499431450801⟩⟩,
        ⟨⟨false,47835829177⟩,⟨false,47906786474⟩⟩, ⟨⟨true,4687432679⟩,⟨true,4677977698⟩⟩,
        ⟨⟨false,479378583⟩,⟨false,480593245⟩⟩, ⟨⟨true,49982651⟩,⟨true,49829239⟩⟩,
        ⟨⟨false,5287190⟩,⟨false,5306765⟩⟩, ⟨⟨true,569371⟩,⟨true,566450⟩⟩,
        ⟨⟨false,61196⟩,⟨false,62085⟩⟩, ⟨⟨true,7051⟩,⟨true,6392⟩⟩,
        ⟨⟨false,504⟩,⟨false,1133⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6360653255776⟩,⟨false,6362240732570⟩⟩,
        ⟨⟨true,502268156323⟩,⟨true,501779148678⟩⟩,
        ⟨⟨false,48076424167⟩,⟨false,48147503895⟩⟩, ⟨⟨true,4712470299⟩,⟨true,4702988247⟩⟩,
        ⟨⟨false,482032598⟩,⟨false,483251624⟩⟩, ⟨⟨true,50267766⟩,⟨true,50113729⟩⟩,
        ⟨⟨false,5318042⟩,⟨false,5337701⟩⟩, ⟨⟨true,572752⟩,⟨true,569811⟩⟩,
        ⟨⟨false,61574⟩,⟨false,62460⟩⟩, ⟨⟨true,7091⟩,⟨true,6432⟩⟩,
        ⟨⟨false,507⟩,⟨false,1139⟩⟩, ⟨⟨true,404⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6376075401146⟩,⟨false,6377667153551⟩⟩, [
        ⟨⟨false,6352019066884⟩,⟨false,6353628257349⟩⟩,
        ⟨⟨true,498661429156⟩,⟨true,498171152156⟩⟩,
        ⟨⟨false,47939287009⟩,⟨false,48010399306⟩⟩, ⟨⟨true,4678907917⟩,⟨true,4669434809⟩⟩,
        ⟨⟨false,480083026⟩,⟨false,481299641⟩⟩, ⟨⟨true,49924295⟩,⟨true,49770639⟩⟩,
        ⟨⟨false,5292019⟩,⟨false,5311660⟩⟩, ⟨⟨true,568991⟩,⟨true,566021⟩⟩,
        ⟨⟨false,61206⟩,⟨false,62143⟩⟩, ⟨⟨true,7067⟩,⟨true,6360⟩⟩,
        ⟨⟨false,488⟩,⟨false,1165⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6376075401146⟩,⟨false,6377667153551⟩⟩,
        ⟨⟨true,501004659564⟩,⟨true,500514576703⟩⟩,
        ⟨⟨false,48180235277⟩,⟨false,48251470085⟩⟩, ⟨⟨true,4703916262⟩,⟨true,4694416055⟩⟩,
        ⟨⟨false,482739477⟩,⟨false,483960457⟩⟩, ⟨⟨true,50209205⟩,⟨true,50054926⟩⟩,
        ⟨⟨false,5322887⟩,⟨false,5342614⟩⟩, ⟨⟨true,572371⟩,⟨true,569378⟩⟩,
        ⟨⟨false,61584⟩,⟨false,62518⟩⟩, ⟨⟨true,7107⟩,⟨true,6400⟩⟩,
        ⟨⟨false,491⟩,⟨false,1171⟩⟩, ⟨⟨true,420⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6386150294557⟩,⟨false,6387745280086⟩⟩, [
        ⟨⟨false,6362046214745⟩,⟨false,6363658676471⟩⟩,
        ⟨⟨true,497685597926⟩,⟨true,497194531225⟩⟩,
        ⟨⟨false,48034448106⟩,⟨false,48105687592⟩⟩, ⟨⟨true,4669608854⟩,⟨true,4660118302⟩⟩,
        ⟨⟨false,480993601⟩,⟨false,482212415⟩⟩, ⟨⟨true,49834967⟩,⟨true,49681008⟩⟩,
        ⟨⟨false,5300779⟩,⟨false,5320501⟩⟩, ⟨⟨true,568150⟩,⟨true,565127⟩⟩,
        ⟨⟨false,61267⟩,⟨false,62252⟩⟩, ⟨⟨true,7083⟩,⟨true,6328⟩⟩,
        ⟨⟨false,472⟩,⟨false,1197⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6386150294557⟩,⟨false,6387745280086⟩⟩,
        ⟨⟨true,500024162575⟩,⟨true,499533291343⟩⟩,
        ⟨⟨false,48275853251⟩,⟨false,48347215372⟩⟩, ⟨⟨true,4694572369⟩,⟨true,4685054679⟩⟩,
        ⟨⟨false,483654460⟩,⟨false,484877644⟩⟩, ⟨⟨true,50119444⟩,⟨true,49964859⟩⟩,
        ⟨⟨false,5331693⟩,⟨false,5351497⟩⟩, ⟨⟨true,571523⟩,⟨true,568481⟩⟩,
        ⟨⟨false,61645⟩,⟨false,62628⟩⟩, ⟨⟨true,7123⟩,⟨true,6368⟩⟩,
        ⟨⟨false,475⟩,⟨false,1203⟩⟩, ⟨⟨true,436⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6392677403456⟩,⟨false,6394274770666⟩⟩, [
        ⟨⟨false,6368531847006⟩,⟨false,6370146715598⟩⟩,
        ⟨⟨true,496954184372⟩,⟨true,496462541076⟩⟩,
        ⟨⟨false,48117059885⟩,⟨false,48188400899⟩⟩, ⟨⟨true,4660263661⟩,⟨true,4650757205⟩⟩,
        ⟨⟨false,482052376⟩,⟨false,483273515⟩⟩, ⟨⟨true,49714842⟩,⟨true,49560527⟩⟩,
        ⟨⟨false,5314410⟩,⟨false,5334222⟩⟩, ⟨⟨true,566620⟩,⟨true,563544⟩⟩,
        ⟨⟨false,61421⟩,⟨false,62454⟩⟩, ⟨⟨true,7087⟩,⟨true,6284⟩⟩,
        ⟨⟨false,456⟩,⟨false,1229⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6392677403456⟩,⟨false,6394274770666⟩⟩,
        ⟨⟨true,499288056989⟩,⟨true,498796609944⟩⟩,
        ⟨⟨false,48358996623⟩,⟨false,48430460447⟩⟩, ⟨⟨true,4685166852⟩,⟨true,4675633212⟩⟩,
        ⟨⟨false,484720091⟩,⟨false,485945608⟩⟩, ⟨⟨true,49998540⟩,⟨true,49843597⟩⟩,
        ⟨⟨false,5345412⟩,⟨false,5365306⟩⟩, ⟨⟨true,569983⟩,⟨true,566888⟩⟩,
        ⟨⟨false,61799⟩,⟨false,62830⟩⟩, ⟨⟨true,7127⟩,⟨true,6324⟩⟩,
        ⟨⟨false,459⟩,⟨false,1235⟩⟩, ⟨⟨true,452⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5188052737658⟩,⟨false,5194300807510⟩⟩, [
        ⟨⟨false,5157110873899⟩,⟨false,5163363767416⟩⟩,
        ⟨⟨true,564402278898⟩,⟨true,563287615781⟩⟩,
        ⟨⟨false,61608307000⟩,⟨false,61778089354⟩⟩, ⟨⟨true,6771175801⟩,⟨true,6747266483⟩⟩,
        ⟨⟨false,739927717⟩,⟨false,743140596⟩⟩, ⟨⟨true,81667224⟩,⟨true,81248629⟩⟩,
        ⟨⟨false,8933041⟩,⟨false,8986424⟩⟩, ⟨⟨true,990114⟩,⟨true,983387⟩⟩,
        ⟨⟨false,108375⟩,⟨false,109241⟩⟩, ⟨⟨true,12087⟩,⟨true,11941⟩⟩,
        ⟨⟨false,1296⟩,⟨false,1359⟩⟩, ⟨⟨true,173⟩,⟨true,119⟩⟩], [
        ⟨⟨false,5188052737658⟩,⟨false,5194300807510⟩⟩,
        ⟨⟨true,567793155350⟩,⟨true,566676356890⟩⟩,
        ⟨⟨false,61979930511⟩,⟨false,62150243064⟩⟩, ⟨⟨true,6812073842⟩,⟨true,6788073361⟩⟩,
        ⟨⟨false,744414351⟩,⟨false,747640927⟩⟩, ⟨⟨true,82163063⟩,⟨true,81742545⟩⟩,
        ⟨⟨false,8987475⟩,⟨false,9041129⟩⟩, ⟨⟨true,996155⟩,⟨true,989395⟩⟩,
        ⟨⟨false,109036⟩,⟨false,109906⟩⟩, ⟨⟨true,12159⟩,⟨true,12014⟩⟩,
        ⟨⟨false,1304⟩,⟨false,1368⟩⟩, ⟨⟨true,174⟩,⟨true,121⟩⟩, ⟨⟨true,11⟩,⟨false,43⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8479183774689⟩,⟨false,8488906284947⟩⟩, [
        ⟨⟨false,8433320287033⟩,⟨false,8443053743954⟩⟩,
        ⟨⟨true,876796657091⟩,⟨true,875090492728⟩⟩,
        ⟨⟨false,91336471665⟩,⟨false,91587872076⟩⟩, ⟨⟨true,9620816224⟩,⟨true,9586662714⟩⟩,
        ⟨⟨false,1011598385⟩,⟨false,1016029560⟩⟩, ⟨⟨true,107845099⟩,⟨true,107286513⟩⟩,
        ⟨⟨false,11432806⟩,⟨false,11501921⟩⟩, ⟨⟨true,1232250⟩,⟨true,1223756⟩⟩,
        ⟨⟨false,131513⟩,⟨false,132603⟩⟩, ⟨⟨true,14365⟩,⟨true,14150⟩⟩,
        ⟨⟨false,1485⟩,⟨false,1601⟩⟩, ⟨⟨true,219⟩,⟨true,114⟩⟩], [
        ⟨⟨false,8479183774689⟩,⟨false,8488906284947⟩⟩,
        ⟨⟨true,881613380275⟩,⟨true,879904438460⟩⟩,
        ⟨⟨false,91844458400⟩,⟨false,92096569705⟩⟩, ⟨⟨true,9674812838⟩,⟨true,9640539238⟩⟩,
        ⟨⟨false,1017339784⟩,⟨false,1021788568⟩⟩, ⟨⟨true,108462086⟩,⟨true,107901095⟩⟩,
        ⟨⟨false,11498862⟩,⟨false,11568307⟩⟩, ⟨⟨true,1239422⟩,⟨true,1230887⟩⟩,
        ⟨⟨false,132280⟩,⟨false,133378⟩⟩, ⟨⟨true,14448⟩,⟨true,14233⟩⟩,
        ⟨⟨false,1494⟩,⟨false,1612⟩⟩, ⟨⟨true,220⟩,⟨true,116⟩⟩, ⟨⟨true,27⟩,⟨false,75⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10549323259104⟩,⟨false,10560923689116⟩⟩, [
        ⟨⟨false,10496644763428⟩,⟨false,10508260941918⟩⟩,
        ⟨⟨true,1044309151226⟩,⟨true,1042295066905⟩⟩,
        ⟨⟨false,104920095651⟩,⟨false,105209383483⟩⟩,
        ⟨⟨true,10731219718⟩,⟨true,10692911598⟩⟩, ⟨⟨false,1101909194⟩,⟨false,1106768553⟩⟩,
        ⟨⟨true,115277740⟩,⟨true,114676660⟩⟩, ⟨⟨false,12038925⟩,⟨false,12112176⟩⟩,
        ⟨⟨true,1282481⟩,⟨true,1273565⟩⟩, ⟨⟨false,135596⟩,⟨false,136767⟩⟩,
        ⟨⟨true,14733⟩,⟨true,14462⟩⟩, ⟨⟨false,1488⟩,⟨false,1654⟩⟩, ⟨⟨true,251⟩,⟨true,98⟩⟩], [
        ⟨⟨false,10549323259104⟩,⟨false,10560923689116⟩⟩,
        ⟨⟨true,1049681036587⟩,⟨true,1047664029923⟩⟩,
        ⟨⟨false,105473392642⟩,⟨false,105763447775⟩⟩,
        ⟨⟨true,10788932443⟩,⟨true,10750495902⟩⟩, ⟨⟨false,1107954706⟩,⟨false,1112832670⟩⟩,
        ⟨⟨true,115919830⟩,⟨true,115316242⟩⟩, ⟨⟨false,12107042⟩,⟨false,12180635⟩⟩,
        ⟨⟨true,1289828⟩,⟨true,1280869⟩⟩, ⟨⟨false,136375⟩,⟨false,137556⟩⟩,
        ⟨⟨true,14816⟩,⟨true,14548⟩⟩, ⟨⟨false,1497⟩,⟨false,1665⟩⟩, ⟨⟨true,252⟩,⟨true,100⟩⟩,
        ⟨⟨true,43⟩,⟨false,107⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11840446460095⟩,⟨false,11853026419122⟩⟩, [
        ⟨⟨false,11784872318380⟩,⟨false,11797471122236⟩⟩,
        ⟨⟨true,1130545530273⟩,⟨true,1128373732094⟩⟩,
        ⟨⟨false,110693258734⟩,⟨false,110999449915⟩⟩,
        ⟨⟨true,11121402766⟩,⟨true,11081520663⟩⟩, ⟨⟨false,1128160584⟩,⟨false,1133156462⟩⟩,
        ⟨⟨true,117068560⟩,⟨true,116456098⟩⟩, ⟨⟨false,12159931⟩,⟨false,12234130⟩⟩,
        ⟨⟨true,1290829⟩,⟨true,1281803⟩⟩, ⟨⟨false,136137⟩,⟨false,137362⟩⟩,
        ⟨⟨true,14796⟩,⟨true,14476⟩⟩, ⟨⟨false,1472⟩,⟨false,1686⟩⟩, ⟨⟨true,283⟩,⟨true,82⟩⟩], [
        ⟨⟨false,11840446460095⟩,⟨false,11853026419122⟩⟩,
        ⟨⟨true,1136112341925⟩,⟨true,1133937610845⟩⟩,
        ⟨⟨false,111259722790⟩,⟨false,111566697113⟩⟩,
        ⟨⟨true,11180010146⟩,⟨true,11139997508⟩⟩, ⟨⟨false,1134266797⟩,⟨false,1139281503⟩⟩,
        ⟨⟨true,117714811⟩,⟨true,117099823⟩⟩, ⟨⟨false,12228329⟩,⟨false,12302875⟩⟩,
        ⟨⟨true,1298196⟩,⟨true,1289127⟩⟩, ⟨⟨false,136917⟩,⟨false,138153⟩⟩,
        ⟨⟨true,14879⟩,⟨true,14562⟩⟩, ⟨⟨false,1481⟩,⟨false,1697⟩⟩, ⟨⟨true,284⟩,⟨true,84⟩⟩,
        ⟨⟨true,59⟩,⟨false,139⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12638899543424⟩,⟨false,12651966759652⟩⟩, [
        ⟨⟨false,12582215539813⟩,⟨false,12595303318858⟩⟩,
        ⟨⟨true,1172502488075⟩,⟨true,1170251093476⟩⟩,
        ⟨⟨false,112906116800⟩,⟨false,113219451618⟩⟩,
        ⟨⟨true,11239564489⟩,⟨true,11199141742⟩⟩, ⟨⟨false,1134448060⟩,⟨false,1139481728⟩⟩,
        ⟨⟨true,117409021⟩,⟨true,116794009⟩⟩, ⟨⟨false,12178171⟩,⟨false,12252565⟩⟩,
        ⟨⟨true,1291855⟩,⟨true,1282773⟩⟩, ⟨⟨false,136166⟩,⟨false,137441⟩⟩,
        ⟨⟨true,14828⟩,⟨true,14460⟩⟩, ⟨⟨false,1456⟩,⟨false,1718⟩⟩, ⟨⟨true,315⟩,⟨true,66⟩⟩], [
        ⟨⟨false,12638899543424⟩,⟨false,12651966759652⟩⟩,
        ⟨⟨true,1178128282620⟩,⟨true,1175873965332⟩⟩,
        ⟨⟨false,113475734371⟩,⟨false,113789856238⟩⟩,
        ⟨⟨true,11298341814⟩,⟨true,11257788075⟩⟩, ⟨⟨false,1140563429⟩,⟨false,1145615962⟩⟩,
        ⟨⟨true,118055771⟩,⟨true,117438228⟩⟩, ⟨⟨false,12246597⟩,⟨false,12321338⟩⟩,
        ⟨⟨true,1299222⟩,⟨true,1290097⟩⟩, ⟨⟨false,136946⟩,⟨false,138232⟩⟩,
        ⟨⟨true,14911⟩,⟨true,14546⟩⟩, ⟨⟨false,1465⟩,⟨false,1729⟩⟩, ⟨⟨true,316⟩,⟨true,68⟩⟩,
        ⟨⟨true,75⟩,⟨false,171⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13128503319948⟩,⟨false,13141796687969⟩⟩, [
        ⟨⟨false,13071458038806⟩,⟨false,13084772785843⟩⟩,
        ⟨⟨true,1191202909161⟩,⟨true,1188911673250⟩⟩,
        ⟨⟨false,113626183564⟩,⟨false,113942307523⟩⟩,
        ⟨⟨true,11267817247⟩,⟨true,11227234920⟩⟩, ⟨⟨false,1135555444⟩,⟨false,1140597506⟩⟩,
        ⟨⟨true,117453525⟩,⟨true,116838064⟩⟩, ⟨⟨false,12179919⟩,⟨false,12254376⟩⟩,
        ⟨⟨true,1291951⟩,⟨true,1282820⟩⟩, ⟨⟨false,136150⟩,⟨false,137473⟩⟩,
        ⟨⟨true,14860⟩,⟨true,14444⟩⟩, ⟨⟨false,1440⟩,⟨false,1750⟩⟩, ⟨⟨true,347⟩,⟨true,50⟩⟩], [
        ⟨⟨false,13128503319948⟩,⟨false,13141796687969⟩⟩,
        ⟨⟨true,1196842792679⟩,⟨true,1194548640085⟩⟩,
        ⟨⟨false,114196356740⟩,⟨false,114513268556⟩⟩,
        ⟨⟨true,11326616760⟩,⟨true,11285903363⟩⟩, ⟨⟨false,1141671700⟩,⟨false,1146732634⟩⟩,
        ⟨⟨true,118100313⟩,⟨true,117482320⟩⟩, ⟨⟨false,12248346⟩,⟨false,12323151⟩⟩,
        ⟨⟨true,1299318⟩,⟨true,1290144⟩⟩, ⟨⟨false,136930⟩,⟨false,138264⟩⟩,
        ⟨⟨true,14943⟩,⟨true,14530⟩⟩, ⟨⟨false,1449⟩,⟨false,1761⟩⟩, ⟨⟨true,348⟩,⟨true,52⟩⟩,
        ⟨⟨true,91⟩,⟨false,203⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13426186128380⟩,⟨false,13439572859676⟩⟩, [
        ⟨⟨false,13369054435943⟩,⟨false,13382462854648⟩⟩,
        ⟨⟨true,1198270536092⟩,⟨true,1195959278141⟩⟩,
        ⟨⟨false,113798197965⟩,⟨false,114115266068⟩⟩,
        ⟨⟨true,11272164933⟩,⟨true,11231546963⟩⟩, ⟨⟨false,1135666040⟩,⟨false,1140709370⟩⟩,
        ⟨⟨true,117456478⟩,⟨true,116840938⟩⟩, ⟨⟨false,12179973⟩,⟨false,12254478⟩⟩,
        ⟨⟨true,1291983⟩,⟨true,1282804⟩⟩, ⟨⟨false,136134⟩,⟨false,137505⟩⟩,
        ⟨⟨true,14892⟩,⟨true,14428⟩⟩, ⟨⟨false,1424⟩,⟨false,1782⟩⟩, ⟨⟨true,379⟩,⟨true,34⟩⟩], [
        ⟨⟨false,13426186128380⟩,⟨false,13439572859676⟩⟩,
        ⟨⟨true,1203912584175⟩,⟨true,1201598410980⟩⟩,
        ⟨⟨false,114368426703⟩,⟨false,114686282792⟩⟩,
        ⟨⟨true,11330965908⟩,⟨true,11290216858⟩⟩, ⟨⟨false,1141782335⟩,⟨false,1146844536⟩⟩,
        ⟨⟨true,118103267⟩,⟨true,117485195⟩⟩, ⟨⟨false,12248400⟩,⟨false,12323253⟩⟩,
        ⟨⟨true,1299350⟩,⟨true,1290128⟩⟩, ⟨⟨false,136914⟩,⟨false,138296⟩⟩,
        ⟨⟨true,14975⟩,⟨true,14514⟩⟩, ⟨⟨false,1433⟩,⟨false,1793⟩⟩, ⟨⟨true,380⟩,⟨true,36⟩⟩,
        ⟨⟨true,107⟩,⟨false,235⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13605649733194⟩,⟨false,13619066152832⟩⟩, [
        ⟨⟨false,13548508898459⟩,⟨false,13561947068753⟩⟩,
        ⟨⟨true,1199921304430⟩,⟨true,1197599747840⟩⟩,
        ⟨⟨false,113816311249⟩,⟨false,114133594111⟩⟩,
        ⟨⟨true,11272389042⟩,⟨true,11231767152⟩⟩, ⟨⟨false,1135668849⟩,⟨false,1140712286⟩⟩,
        ⟨⟨true,117456544⟩,⟨true,116840956⟩⟩, ⟨⟨false,12179957⟩,⟨false,12254510⟩⟩,
        ⟨⟨true,1292015⟩,⟨true,1282788⟩⟩, ⟨⟨false,136118⟩,⟨false,137537⟩⟩,
        ⟨⟨true,14924⟩,⟨true,14412⟩⟩, ⟨⟨false,1408⟩,⟨false,1814⟩⟩, ⟨⟨true,411⟩,⟨true,18⟩⟩], [
        ⟨⟨false,13605649733194⟩,⟨false,13619066152832⟩⟩,
        ⟨⟨true,1205563463594⟩,⟨true,1203238991753⟩⟩,
        ⟨⟨false,114386541413⟩,⟨false,114704612270⟩⟩,
        ⟨⟨true,11331190036⟩,⟨true,11290437066⟩⟩, ⟨⟨false,1141785145⟩,⟨false,1146847452⟩⟩,
        ⟨⟨true,118103333⟩,⟨true,117485213⟩⟩, ⟨⟨false,12248384⟩,⟨false,12323285⟩⟩,
        ⟨⟨true,1299382⟩,⟨true,1290112⟩⟩, ⟨⟨false,136898⟩,⟨false,138328⟩⟩,
        ⟨⟨true,15007⟩,⟨true,14498⟩⟩, ⟨⟨false,1417⟩,⟨false,1825⟩⟩, ⟨⟨true,412⟩,⟨true,20⟩⟩,
        ⟨⟨true,123⟩,⟨false,267⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13712920778740⟩,⟨false,13726353944415⟩⟩, [
        ⟨⟨false,13655777390329⟩,⟨false,13669232332765⟩⟩,
        ⟨⟨true,1199339321607⟩,⟨true,1197011804653⟩⟩,
        ⟨⟨false,113821356125⟩,⟨false,114138711518⟩⟩,
        ⟨⟨true,11272339779⟩,⟨true,11231716845⟩⟩, ⟨⟨false,1135669347⟩,⟨false,1140712842⟩⟩,
        ⟨⟨true,117456559⟩,⟨true,116840923⟩⟩, ⟨⟨false,12179941⟩,⟨false,12254542⟩⟩,
        ⟨⟨true,1292032⟩,⟨true,1282757⟩⟩, ⟨⟨false,136102⟩,⟨false,137569⟩⟩,
        ⟨⟨true,14941⟩,⟨true,14381⟩⟩, ⟨⟨false,1392⟩,⟨false,1846⟩⟩, ⟨⟨true,428⟩,⟨false,13⟩⟩], [
        ⟨⟨false,13712920778740⟩,⟨false,13726353944415⟩⟩,
        ⟨⟨true,1204981455765⟩,⟨true,1202651023787⟩⟩,
        ⟨⟨false,114391586550⟩,⟨false,114709729938⟩⟩,
        ⟨⟨true,11331140770⟩,⟨true,11290386756⟩⟩, ⟨⟨false,1141785643⟩,⟨false,1146848008⟩⟩,
        ⟨⟨true,118103348⟩,⟨true,117485180⟩⟩, ⟨⟨false,12248368⟩,⟨false,12323317⟩⟩,
        ⟨⟨true,1299399⟩,⟨true,1290081⟩⟩, ⟨⟨false,136882⟩,⟨false,138360⟩⟩,
        ⟨⟨true,15024⟩,⟨true,14467⟩⟩, ⟨⟨false,1401⟩,⟨false,1857⟩⟩, ⟨⟨true,429⟩,⟨false,11⟩⟩,
        ⟨⟨true,139⟩,⟨false,299⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13776492783939⟩,⟨false,13789945932616⟩⟩, [
        ⟨⟨false,13719335882838⟩,⟨false,13732810876288⟩⟩,
        ⟨⟨true,1198060124474⟩,⟨true,1195728626190⟩⟩,
        ⟨⟨false,113848235403⟩,⟨false,114165740330⟩⟩,
        ⟨⟨true,11271752437⟩,⟨true,11231124636⟩⟩, ⟨⟨false,1135682615⟩,⟨false,1140726292⟩⟩,
        ⟨⟨true,117456275⟩,⟨true,116840586⟩⟩, ⟨⟨false,12179927⟩,⟨false,12254576⟩⟩,
        ⟨⟨true,1292048⟩,⟨true,1282725⟩⟩, ⟨⟨false,136086⟩,⟨false,137601⟩⟩,
        ⟨⟨true,14957⟩,⟨true,14349⟩⟩, ⟨⟨false,1376⟩,⟨false,1878⟩⟩, ⟨⟨true,444⟩,⟨false,45⟩⟩], [
        ⟨⟨false,13776492783939⟩,⟨false,13789945932616⟩⟩,
        ⟨⟨true,1203701963314⟩,⟨true,1201367550788⟩⟩,
        ⟨⟨false,114418472509⟩,⟨false,114736765431⟩⟩,
        ⟨⟨true,11330553270⟩,⟨true,11289794390⟩⟩, ⟨⟨false,1141798913⟩,⟨false,1146861459⟩⟩,
        ⟨⟨true,118103064⟩,⟨true,117484843⟩⟩, ⟨⟨false,12248354⟩,⟨false,12323351⟩⟩,
        ⟨⟨true,1299415⟩,⟨true,1290049⟩⟩, ⟨⟨false,136866⟩,⟨false,138392⟩⟩,
        ⟨⟨true,15040⟩,⟨true,14435⟩⟩, ⟨⟨false,1385⟩,⟨false,1889⟩⟩, ⟨⟨true,445⟩,⟨false,43⟩⟩,
        ⟨⟨true,155⟩,⟨false,331⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13813848923143⟩,⟨false,13827319892133⟩⟩, [
        ⟨⟨false,13756668856727⟩,⟨false,13770161740067⟩⟩,
        ⟨⟨true,1196756975619⟩,⟨true,1194422701102⟩⟩,
        ⟨⟨false,113894393342⟩,⟨false,114212074233⟩⟩,
        ⟨⟨true,11270093826⟩,⟨true,11229457069⟩⟩, ⟨⟨false,1135743021⟩,⟨false,1140787163⟩⟩,
        ⟨⟨true,117454069⟩,⟨true,116838315⟩⟩, ⟨⟨false,12179985⟩,⟨false,12254683⟩⟩,
        ⟨⟨true,1292064⟩,⟨true,1282693⟩⟩, ⟨⟨false,136070⟩,⟨false,137633⟩⟩,
        ⟨⟨true,14973⟩,⟨true,14317⟩⟩, ⟨⟨false,1360⟩,⟨false,1910⟩⟩, ⟨⟨true,460⟩,⟨false,77⟩⟩], [
        ⟨⟨false,13813848923143⟩,⟨false,13827319892133⟩⟩,
        ⟨⟨true,1202397982112⟩,⟨true,1200060794400⟩⟩,
        ⟨⟨false,114464660773⟩,⟨false,114783129668⟩⟩,
        ⟨⟨true,11328893539⟩,⟨true,11288125698⟩⟩, ⟨⟨false,1141859362⟩,⟨false,1146922373⟩⟩,
        ⟨⟨true,118100857⟩,⟨true,117482567⟩⟩, ⟨⟨false,12248412⟩,⟨false,12323458⟩⟩,
        ⟨⟨true,1299431⟩,⟨true,1290017⟩⟩, ⟨⟨false,136850⟩,⟨false,138424⟩⟩,
        ⟨⟨true,15056⟩,⟨true,14403⟩⟩, ⟨⟨false,1369⟩,⟨false,1921⟩⟩, ⟨⟨true,461⟩,⟨false,75⟩⟩,
        ⟨⟨true,171⟩,⟨false,363⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13835614527814⟩,⟨false,13849099518597⟩⟩, [
        ⟨⟨false,13778407261161⟩,⟨false,13791914220678⟩⟩,
        ⟨⟨true,1195675178703⟩,⟨true,1193338926120⟩⟩,
        ⟨⟨false,113948619736⟩,⟨false,114266470245⟩⟩,
        ⟨⟨true,11267355767⟩,⟨true,11226707038⟩⟩, ⟨⟨false,1135882252⟩,⟨false,1140927209⟩⟩,
        ⟨⟨true,117446960⟩,⟨true,116831110⟩⟩, ⟨⟨false,12180328⟩,⟨false,12255076⟩⟩,
        ⟨⟨true,1292070⟩,⟨true,1282651⟩⟩, ⟨⟨false,136054⟩,⟨false,137665⟩⟩,
        ⟨⟨true,14989⟩,⟨true,14285⟩⟩, ⟨⟨false,1344⟩,⟨false,1942⟩⟩, ⟨⟨true,476⟩,⟨false,109⟩⟩], [
        ⟨⟨false,13835614527814⟩,⟨false,13849099518597⟩⟩,
        ⟨⟨true,1201314811829⟩,⟨true,1198975646958⟩⟩,
        ⟨⟨false,114518957012⟩,⟨false,114837595562⟩⟩,
        ⟨⟨true,11326151907⟩,⟨true,11285372084⟩⟩, ⟨⟨false,1141998776⟩,⟨false,1147062603⟩⟩,
        ⟨⟨true,118093742⟩,⟨true,117475355⟩⟩, ⟨⟨false,12248756⟩,⟨false,12323852⟩⟩,
        ⟨⟨true,1299437⟩,⟨true,1289975⟩⟩, ⟨⟨false,136834⟩,⟨false,138456⟩⟩,
        ⟨⟨true,15072⟩,⟨true,14371⟩⟩, ⟨⟨false,1353⟩,⟨false,1953⟩⟩, ⟨⟨true,477⟩,⟨false,107⟩⟩,
        ⟨⟨true,187⟩,⟨false,395⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13848189069484⟩,⟨false,13861684319546⟩⟩, [
        ⟨⟨false,13790955342419⟩,⟨false,13804472597120⟩⟩,
        ⟨⟨true,1194863325035⟩,⟨true,1192525635536⟩⟩,
        ⟨⟨false,114001373735⟩,⟨false,114319372960⟩⟩,
        ⟨⟨true,11263912807⟩,⟨true,11223250772⟩⟩, ⟨⟨false,1136107920⟩,⟨false,1141154012⟩⟩,
        ⟨⟨true,117432127⟩,⟨true,116816142⟩⟩, ⟨⟨false,12181287⟩,⟨false,12256088⟩⟩,
        ⟨⟨true,1292029⟩,⟨true,1282562⟩⟩, ⟨⟨false,136038⟩,⟨false,137697⟩⟩,
        ⟨⟨true,15005⟩,⟨true,14253⟩⟩, ⟨⟨false,1328⟩,⟨false,1974⟩⟩, ⟨⟨true,492⟩,⟨false,141⟩⟩], [
        ⟨⟨false,13848189069484⟩,⟨false,13861684319546⟩⟩,
        ⟨⟨true,1200501231194⟩,⟨true,1198160630008⟩⟩,
        ⟨⟨false,114571824209⟩,⟨false,114890611561⟩⟩,
        ⟨⟨true,11322701497⟩,⟨true,11281908350⟩⟩, ⟨⟨false,1142224938⟩,⟨false,1147289900⟩⟩,
        ⟨⟨true,118078874⟩,⟨true,117460353⟩⟩, ⟨⟨false,12249719⟩,⟨false,12324867⟩⟩,
        ⟨⟨true,1299396⟩,⟨true,1289886⟩⟩, ⟨⟨false,136818⟩,⟨false,138488⟩⟩,
        ⟨⟨true,15088⟩,⟨true,14339⟩⟩, ⟨⟨false,1337⟩,⟨false,1985⟩⟩, ⟨⟨true,493⟩,⟨false,139⟩⟩,
        ⟨⟨true,203⟩,⟨false,427⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13855392282637⟩,⟨false,13868894678425⟩⟩, [
        ⟨⟨false,13798135600783⟩,⟨false,13811660021386⟩⟩,
        ⟨⟨true,1194290980035⟩,⟨true,1191952250714⟩⟩,
        ⟨⟨false,114047127736⟩,⟨false,114365249855⟩⟩,
        ⟨⟨true,11260244574⟩,⟨true,11219569328⟩⟩, ⟨⟨false,1136402861⟩,⟨false,1141450305⟩⟩,
        ⟨⟨true,117408365⟩,⟨true,116792205⟩⟩, ⟨⟨false,12183187⟩,⟨false,12258050⟩⟩,
        ⟨⟨true,1291898⟩,⟨true,1282381⟩⟩, ⟨⟨false,136025⟩,⟨false,137733⟩⟩,
        ⟨⟨true,15021⟩,⟨true,14221⟩⟩, ⟨⟨false,1312⟩,⟨false,2006⟩⟩, ⟨⟨true,508⟩,⟨false,173⟩⟩], [
        ⟨⟨false,13855392282637⟩,⟨false,13868894678425⟩⟩,
        ⟨⟨true,1199927045774⟩,⟨true,1197585404801⟩⟩,
        ⟨⟨false,114617726190⟩,⟨false,114936636576⟩⟩,
        ⟨⟨true,11319021331⟩,⟨true,11278214952⟩⟩, ⟨⟨false,1142520844⟩,⟨false,1147587159⟩⟩,
        ⟨⟨true,118055032⟩,⟨true,117436338⟩⟩, ⟨⟨false,12251624⟩,⟨false,12326832⟩⟩,
        ⟨⟨true,1299265⟩,⟨true,1289705⟩⟩, ⟨⟨false,136805⟩,⟨false,138524⟩⟩,
        ⟨⟨true,15104⟩,⟨true,14307⟩⟩, ⟨⟨false,1321⟩,⟨false,2017⟩⟩, ⟨⟨true,509⟩,⟨false,171⟩⟩,
        ⟨⟨true,219⟩,⟨false,459⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13859483693003⟩,⟨false,13872990886574⟩⟩, [
        ⟨⟨false,13802208600962⟩,⟨false,13815737828447⟩⟩,
        ⟨⟨true,1193904865694⟩,⟨true,1191565398050⟩⟩,
        ⟨⟨false,114083806638⟩,⟨false,114402026431⟩⟩,
        ⟨⟨true,11256753110⟩,⟨true,11216065707⟩⟩, ⟨⟨false,1136735896⟩,⟨false,1141784792⟩⟩,
        ⟨⟨true,117376552⟩,⟨true,116760184⟩⟩, ⟨⟨false,12186211⟩,⟨false,12261141⟩⟩,
        ⟨⟨true,1291630⟩,⟨true,1282062⟩⟩, ⟨⟨false,136030⟩,⟨false,137786⟩⟩,
        ⟨⟨true,15037⟩,⟨true,14189⟩⟩, ⟨⟨false,1296⟩,⟨false,2038⟩⟩, ⟨⟨true,524⟩,⟨false,205⟩⟩], [
        ⟨⟨false,13859483693003⟩,⟨false,13872990886574⟩⟩,
        ⟨⟨true,1199539178902⟩,⟨true,1197196799139⟩⟩,
        ⟨⟨false,114654572266⟩,⟨false,114973580504⟩⟩,
        ⟨⟨true,11315513888⟩,⟨true,11274695324⟩⟩, ⟨⟨false,1142855410⟩,⟨false,1147923184⟩⟩,
        ⟨⟨true,118023071⟩,⟨true,117404171⟩⟩, ⟨⟨false,12254663⟩,⟨false,12329938⟩⟩,
        ⟨⟨true,1298995⟩,⟨true,1289385⟩⟩, ⟨⟨false,136810⟩,⟨false,138577⟩⟩,
        ⟨⟨true,15120⟩,⟨true,14275⟩⟩, ⟨⟨false,1305⟩,⟨false,2049⟩⟩, ⟨⟨true,525⟩,⟨false,203⟩⟩,
        ⟨⟨true,235⟩,⟨false,491⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13861787958343⟩,⟨false,13875298280566⟩⟩, [
        ⟨⟨false,13804498935547⟩,⟨false,13818031293940⟩⟩,
        ⟨⟨true,1193653017112⟩,⟨true,1191313036456⟩⟩,
        ⟨⟨false,114111543341⟩,⟨false,114429838587⟩⟩,
        ⟨⟨true,11253693682⟩,⟨true,11212995730⟩⟩, ⟨⟨false,1137073870⟩,⟨false,1142124213⟩⟩,
        ⟨⟨true,117339177⟩,⟨true,116722579⟩⟩, ⟨⟨false,12190332⟩,⟨false,12265334⟩⟩,
        ⟨⟨true,1291194⟩,⟨true,1281575⟩⟩, ⟨⟨false,136056⟩,⟨false,137861⟩⟩,
        ⟨⟨true,15053⟩,⟨true,14157⟩⟩, ⟨⟨false,1280⟩,⟨false,2070⟩⟩, ⟨⟨true,540⟩,⟨false,237⟩⟩], [
        ⟨⟨false,13861787958343⟩,⟨false,13875298280566⟩⟩,
        ⟨⟨true,1199285793678⟩,⟨true,1196942900094⟩⟩,
        ⟨⟨false,114682478735⟩,⟨false,115001562635⟩⟩,
        ⟨⟨true,11312435675⟩,⟨true,11271606524⟩⟩, ⟨⟨false,1143195468⟩,⟨false,1148264691⟩⟩,
        ⟨⟨true,117985464⟩,⟨true,117366335⟩⟩, ⟨⟨false,12258811⟩,⟨false,12334155⟩⟩,
        ⟨⟨true,1298556⟩,⟨true,1288896⟩⟩, ⟨⟨false,136837⟩,⟨false,138652⟩⟩,
        ⟨⟨true,15136⟩,⟨true,14243⟩⟩, ⟨⟨false,1289⟩,⟨false,2081⟩⟩, ⟨⟨true,541⟩,⟨false,235⟩⟩,
        ⟨⟨true,251⟩,⟨false,523⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,422133928521⟩,⟨false,431950996626⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,422133928521⟩,⟨false,431950996626⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z77B1
