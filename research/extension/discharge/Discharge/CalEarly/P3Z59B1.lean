import Discharge.CalEarly.P3Z59D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z59B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z59D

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

private def midA : Iv := ⟨⟨false,22576870633652⟩,⟨false,22578907760871⟩⟩
private def halfA : Iv := ⟨⟨false,4011744247421⟩,⟨false,4011807332911⟩⟩
private def midB : Iv := ⟨⟨false,30680335054744⟩,⟨false,30681385161099⟩⟩
private def halfB : Iv := ⟨⟨false,4090670067317⟩,⟨false,4091720173672⟩⟩
private def midDiff : Iv := ⟨⟨true,8103464421095⟩,⟨true,8102477400226⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4137913283712⟩,⟨true,4137860273147⟩⟩,
    ⟨⟨false,131999055616⟩,⟨false,131999975063⟩⟩, ⟨⟨false,1174933597⟩,⟨false,1175024369⟩⟩,
    ⟨⟨true,13619100⟩,⟨true,13618981⟩⟩, ⟨⟨true,1043219⟩,⟨true,1043128⟩⟩,
    ⟨⟨false,10933⟩,⟨false,10936⟩⟩, ⟨⟨false,1352⟩,⟨false,1355⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4137860518291⟩,⟨false,4137913074458⟩⟩,
    ⟨⟨false,129982721487⟩,⟨false,130018705043⟩⟩, ⟨⟨false,1421797833⟩,⟨false,1422463768⟩⟩,
    ⟨⟨true,11798549⟩,⟨true,11786298⟩⟩, ⟨⟨true,1244095⟩,⟨true,1242861⟩⟩,
    ⟨⟨false,4802⟩,⟨false,4823⟩⟩, ⟨⟨false,1858⟩,⟨false,1866⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1812280887714⟩,⟨false,1812875592914⟩⟩, [
        ⟨⟨false,1800903607436⟩,⟨false,1801503786203⟩⟩,
        ⟨⟨true,202045660350⟩,⟨true,201884576128⟩⟩,
        ⟨⟨false,22662748017⟩,⟨false,22691591491⟩⟩, ⟨⟨true,2551975965⟩,⟨true,2547497862⟩⟩,
        ⟨⟨false,286748435⟩,⟨false,287394604⟩⟩, ⟨⟨true,32408917⟩,⟨true,32319706⟩⟩,
        ⟨⟨false,3647570⟩,⟨false,3659553⟩⟩, ⟨⟨true,413786⟩,⟨true,412182⟩⟩,
        ⟨⟨false,46625⟩,⟨false,46859⟩⟩, ⟨⟨true,5333⟩,⟨true,5261⟩⟩,
        ⟨⟨false,576⟩,⟨false,626⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1812280887714⟩,⟨false,1812875592914⟩⟩,
        ⟨⟨true,203324585324⟩,⟨true,203163495539⟩⟩,
        ⟨⟨false,22806705389⟩,⟨false,22835620828⟩⟩, ⟨⟨true,2568218002⟩,⟨true,2563723577⟩⟩,
        ⟨⟨false,288579677⟩,⟨false,289228630⟩⟩, ⟨⟨true,32616286⟩,⟨true,32526648⟩⟩,
        ⟨⟨false,3670989⟩,⟨false,3683031⟩⟩, ⟨⟨true,416445⟩,⟨true,414834⟩⟩,
        ⟨⟨false,46926⟩,⟨false,47161⟩⟩, ⟨⟨true,5366⟩,⟨true,5296⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3133358618861⟩,⟨false,3134336713503⟩⟩, [
        ⟨⟨false,3115688412693⟩,⟨false,3116675964046⟩⟩,
        ⟨⟨true,330453227748⟩,⟨true,330185919673⟩⟩,
        ⟨⟨false,35205778907⟩,⟨false,35251863277⟩⟩, ⟨⟨true,3782810501⟩,⟨true,3775955799⟩⟩,
        ⟨⟨false,407278316⟩,⟨false,408226831⟩⟩, ⟨⟨true,44292231⟩,⟨true,44166315⟩⟩,
        ⟨⟨false,4813949⟩,⟨false,4830282⟩⟩, ⟨⟨true,529337⟩,⟨true,527201⟩⟩,
        ⟨⟨false,57972⟩,⟨false,58298⟩⟩, ⟨⟨true,6490⟩,⟨true,6363⟩⟩,
        ⟨⟨false,665⟩,⟨false,763⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3133358618861⟩,⟨false,3134336713503⟩⟩,
        ⟨⟨true,332348438926⟩,⟨true,332081169687⟩⟩,
        ⟨⟨false,35410207894⟩,⟨false,35456394586⟩⟩, ⟨⟨true,3805002684⟩,⟨true,3798125186⟩⟩,
        ⟨⟨false,409694763⟩,⟨false,410647053⟩⟩, ⟨⟨true,44557450⟩,⟨true,44430971⟩⟩,
        ⟨⟨false,4843073⟩,⟨false,4859477⟩⟩, ⟨⟨true,532564⟩,⟨true,530418⟩⟩,
        ⟨⟨false,58326⟩,⟨false,58659⟩⟩, ⟨⟨true,6525⟩,⟨true,6402⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4088395456029⟩,⟨false,4089614519167⟩⟩, [
        ⟨⟨false,4067429343469⟩,⟨false,4068660581298⟩⟩,
        ⟨⟨true,409513147273⟩,⟨true,409176112130⟩⟩,
        ⟨⟨false,41778362691⟩,⟨false,41834486734⟩⟩, ⟨⟨true,4332279144⟩,⟨true,4324223411⟩⟩,
        ⟨⟨false,453126743⟩,⟨false,454206959⟩⟩, ⟨⟨true,48149334⟩,⟨true,48009662⟩⟩,
        ⟨⟨false,5136875⟩,⟨false,5154630⟩⟩, ⟨⟨true,556687⟩,⟨true,554384⟩⟩,
        ⟨⟨false,60244⟩,⟨false,60630⟩⟩, ⟨⟨true,6710⟩,⟨true,6533⟩⟩,
        ⟨⟨false,657⟩,⟨false,804⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4088395456029⟩,⟨false,4089614519167⟩⟩,
        ⟨⟨true,411683252282⟩,⟨true,411346299872⟩⟩,
        ⟨⟨false,42005783284⟩,⟨false,42062021681⟩⟩, ⟨⟨true,4356401029⟩,⟨true,4348320145⟩⟩,
        ⟨⟨false,455705135⟩,⟨false,456789450⟩⟩, ⟨⟨true,48428233⟩,⟨true,48287954⟩⟩,
        ⟨⟨false,5167152⟩,⟨false,5184982⟩⟩, ⟨⟨true,560013⟩,⟨true,557700⟩⟩,
        ⟨⟨false,60607⟩,⟨false,60999⟩⟩, ⟨⟨true,6745⟩,⟨true,6574⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4773096143419⟩,⟨false,4774462050131⟩⟩, [
        ⟨⟨false,4750524717605⟩,⟨false,4751904535878⟩⟩,
        ⟨⟨true,456240179637⟩,⟨true,455857451855⟩⟩,
        ⟨⟨false,44980606353⟩,⟨false,45042385614⟩⟩, ⟨⟨true,4553335218⟩,⟨true,4544710754⟩⟩,
        ⟨⟨false,468363537⟩,⟨false,469495877⟩⟩, ⟨⟨true,49210556⟩,⟨true,49066324⟩⟩,
        ⟨⟨false,5210392⟩,⟨false,5228562⟩⟩, ⟨⟨true,561874⟩,⟨true,559497⟩⟩,
        ⟨⟨false,60579⟩,⟨false,61017⟩⟩, ⟨⟨true,6759⟩,⟨true,6534⟩⟩,
        ⟨⟨false,641⟩,⟨false,836⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4773096143419⟩,⟨false,4774462050131⟩⟩,
        ⟨⟨true,458520788309⟩,⟨true,458138172454⟩⟩,
        ⟨⟨false,45215665382⟩,⟨false,45277563410⟩⟩, ⟨⟨true,4577987600⟩,⟨true,4569337220⟩⟩,
        ⟨⟨false,470978794⟩,⟨false,472115322⟩⟩, ⟨⟨true,49492035⟩,⟨true,49347192⟩⟩,
        ⟨⟨false,5240850⟩,⟨false,5259095⟩⟩, ⟨⟨true,565214⟩,⟨true,562826⟩⟩,
        ⟨⟨false,60944⟩,⟨false,61387⟩⟩, ⟨⟨true,6794⟩,⟨true,6575⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5259918251900⟩,⟨false,5261370161258⟩⟩, [
        ⟨⟨false,5236642081200⟩,⟨false,5238108927638⟩⟩,
        ⟨⟨true,482331542741⟩,⟨true,481918851753⟩⟩,
        ⟨⟨false,46386508179⟩,⟨false,46451324445⟩⟩, ⟨⟨true,4629882407⟩,⟨true,4621012932⟩⟩,
        ⟨⟨false,472528881⟩,⟨false,473679167⟩⟩, ⟨⟨true,49440478⟩,⟨true,49294971⟩⟩,
        ⟨⟨false,5222995⟩,⟨false,5241281⟩⟩, ⟨⟨true,562604⟩,⟨true,560173⟩⟩,
        ⟨⟨false,60594⟩,⟨false,61080⟩⟩, ⟨⟨true,6791⟩,⟨true,6518⟩⟩,
        ⟨⟨false,625⟩,⟨false,868⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5259918251900⟩,⟨false,5261370161258⟩⟩,
        ⟨⟨true,484650384874⟩,⟨true,484237820852⟩⟩,
        ⟨⟨false,46623655207⟩,⟨false,46688591721⟩⟩, ⟨⟨true,4654649625⟩,⟨true,4645754021⟩⟩,
        ⟨⟨false,475150461⟩,⟨false,476304957⟩⟩, ⟨⟨true,49722309⟩,⟨true,49576189⟩⟩,
        ⟨⟨false,5253472⟩,⟨false,5271836⟩⟩, ⟨⟨true,565944⟩,⟨true,563503⟩⟩,
        ⟨⟨false,60959⟩,⟨false,61450⟩⟩, ⟨⟨true,6826⟩,⟨true,6559⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5603182608395⟩,⟨false,5604682199142⟩⟩, [
        ⟨⟨false,5579644183980⟩,⟨false,5581159253961⟩⟩,
        ⟨⟨true,495665242770⟩,⟨true,495232826982⟩⟩,
        ⟨⟨false,46909508562⟩,⟨false,46975836222⟩⟩, ⟨⟨true,4650752279⟩,⟨true,4641792062⟩⟩,
        ⟨⟨false,473363291⟩,⟨false,474518535⟩⟩, ⟨⟨true,49474589⟩,⟨true,49328798⟩⟩,
        ⟨⟨false,5224356⟩,⟨false,5242701⟩⟩, ⟨⟨true,562686⟩,⟨true,560205⟩⟩,
        ⟨⟨false,60578⟩,⟨false,61112⟩⟩, ⟨⟨true,6823⟩,⟨true,6502⟩⟩,
        ⟨⟨false,609⟩,⟨false,900⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5603182608395⟩,⟨false,5604682199142⟩⟩,
        ⟨⟨true,497994498481⟩,⟨true,497562215463⟩⟩,
        ⟨⟨false,47147073994⟩,⟨false,47213522331⟩⟩, ⟨⟨true,4675536509⟩,⟨true,4666550123⟩⟩,
        ⟨⟨false,475985564⟩,⟨false,477145020⟩⟩, ⟨⟨true,49756447⟩,⟨true,49610044⟩⟩,
        ⟨⟨false,5254835⟩,⟨false,5273259⟩⟩, ⟨⟨true,566027⟩,⟨true,563535⟩⟩,
        ⟨⟨false,60943⟩,⟨false,61482⟩⟩, ⟨⟨true,6858⟩,⟨true,6543⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5843218405586⟩,⟨false,5844742287245⟩⟩, [
        ⟨⟨false,5819608663448⟩,⟨false,5821148259532⟩⟩,
        ⟨⟨true,501426057789⟩,⟨true,500980563454⟩⟩,
        ⟨⟨false,47051560433⟩,⟨false,47118537667⟩⟩, ⟨⟨true,4654387401⟩,⟨true,4645401910⟩⟩,
        ⟨⟨false,473457247⟩,⟨false,474613423⟩⟩, ⟨⟨true,49477137⟩,⟨true,49331273⟩⟩,
        ⟨⟨false,5224399⟩,⟨false,5242793⟩⟩, ⟨⟨true,562718⟩,⟨true,560189⟩⟩,
        ⟨⟨false,60562⟩,⟨false,61144⟩⟩, ⟨⟨true,6855⟩,⟨true,6486⟩⟩,
        ⟨⟨false,593⟩,⟨false,932⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5843218405586⟩,⟨false,5844742287245⟩⟩,
        ⟨⟨true,503757124393⟩,⟨true,503311764140⟩⟩,
        ⟨⟨false,47289173040⟩,⟨false,47356271036⟩⟩, ⟨⟨true,4679172890⟩,⟨true,4670161224⟩⟩,
        ⟨⟨false,476079554⟩,⟨false,477239942⟩⟩, ⟨⟨true,49758995⟩,⟨true,49612522⟩⟩,
        ⟨⟨false,5254878⟩,⟨false,5273351⟩⟩, ⟨⟨true,566059⟩,⟨true,563519⟩⟩,
        ⟨⟨false,60927⟩,⟨false,61514⟩⟩, ⟨⟨true,6890⟩,⟨true,6527⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6009679292588⟩,⟨false,6011213750374⟩⟩, [
        ⟨⟨false,5986061171407⟩,⟨false,5987611399033⟩⟩,
        ⟨⟨true,502936405428⟩,⟨true,502482150632⟩⟩,
        ⟨⟨false,47068170925⟩,⟨false,47135331227⟩⟩, ⟨⟨true,4654594150⟩,⟨true,4645605286⟩⟩,
        ⟨⟨false,473459866⟩,⟨false,474616140⟩⟩, ⟨⟨true,49477200⟩,⟨true,49331288⟩⟩,
        ⟨⟨false,5224383⟩,⟨false,5242825⟩⟩, ⟨⟨true,562750⟩,⟨true,560173⟩⟩,
        ⟨⟨false,60546⟩,⟨false,61176⟩⟩, ⟨⟨true,6887⟩,⟨true,6470⟩⟩,
        ⟨⟨false,577⟩,⟨false,964⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6009679292588⟩,⟨false,6011213750374⟩⟩,
        ⟨⟨true,505267574570⟩,⟨true,504813453847⟩⟩,
        ⟨⟨false,47305784860⟩,⟨false,47373065934⟩⟩, ⟨⟨true,4679379655⟩,⟨true,4670364618⟩⟩,
        ⟨⟨false,476082174⟩,⟨false,477242659⟩⟩, ⟨⟨true,49759058⟩,⟨true,49612537⟩⟩,
        ⟨⟨false,5254862⟩,⟨false,5273383⟩⟩, ⟨⟨true,566091⟩,⟨true,563503⟩⟩,
        ⟨⟨false,60911⟩,⟨false,61546⟩⟩, ⟨⟨true,6922⟩,⟨true,6511⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6124159179607⟩,⟨false,6125700869050⟩⟩, [
        ⟨⟨false,6100537949669⟩,⟨false,6102095436766⟩⟩,
        ⟨⟨true,502258061006⟩,⟨true,501797852972⟩⟩,
        ⟨⟨false,47074320485⟩,⟨false,47141560746⟩⟩, ⟨⟨true,4654531281⟩,⟨true,4645541204⟩⟩,
        ⟨⟨false,473460536⟩,⟨false,474616871⟩⟩, ⟨⟨true,49477213⟩,⟨true,49331253⟩⟩,
        ⟨⟨false,5224367⟩,⟨false,5242857⟩⟩, ⟨⟨true,562767⟩,⟨true,560142⟩⟩,
        ⟨⟨false,60530⟩,⟨false,61208⟩⟩, ⟨⟨true,6904⟩,⟨true,6439⟩⟩,
        ⟨⟨false,561⟩,⟨false,996⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6124159179607⟩,⟨false,6125700869050⟩⟩,
        ⟨⟨true,504589198271⟩,⟨true,504129124587⟩⟩,
        ⟨⟨false,47311934769⟩,⟨false,47379295803⟩⟩, ⟨⟨true,4679316783⟩,⟨true,4670300534⟩⟩,
        ⟨⟨false,476082844⟩,⟨false,477243390⟩⟩, ⟨⟨true,49759071⟩,⟨true,49612502⟩⟩,
        ⟨⟨false,5254846⟩,⟨false,5273415⟩⟩, ⟨⟨true,566108⟩,⟨true,563472⟩⟩,
        ⟨⟨false,60895⟩,⟨false,61578⟩⟩, ⟨⟨true,6939⟩,⟨true,6480⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6202236674120⟩,⟨false,6203786577455⟩⟩, [
        ⟨⟨false,6178597428273⟩,⟨false,6180163207611⟩⟩,
        ⟨⟨true,500619481559⟩,⟨true,500155163513⟩⟩,
        ⟨⟨false,47110187236⟩,⟨false,47177591310⟩⟩, ⟨⟨true,4653716049⟩,⟨true,4644720248⟩⟩,
        ⟨⟨false,473479677⟩,⟨false,474636220⟩⟩, ⟨⟨true,49476772⟩,⟨true,49330761⟩⟩,
        ⟨⟨false,5224357⟩,⟨false,5242895⟩⟩, ⟨⟨true,562783⟩,⟨true,560110⟩⟩,
        ⟨⟨false,60514⟩,⟨false,61240⟩⟩, ⟨⟨true,6920⟩,⟨true,6407⟩⟩,
        ⟨⟨false,545⟩,⟨false,1028⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6202236674120⟩,⟨false,6203786577455⟩⟩,
        ⟨⟨true,502950209201⟩,⟨true,502486026545⟩⟩,
        ⟨⟨false,47347811142⟩,⟨false,47415335995⟩⟩, ⟨⟨true,4678501316⟩,⟨true,4669479344⟩⟩,
        ⟨⟨false,476101990⟩,⟨false,477262745⟩⟩, ⟨⟨true,49758630⟩,⟨true,49612010⟩⟩,
        ⟨⟨false,5254836⟩,⟨false,5273453⟩⟩, ⟨⟨true,566124⟩,⟨true,563440⟩⟩,
        ⟨⟨false,60879⟩,⟨false,61610⟩⟩, ⟨⟨true,6955⟩,⟨true,6448⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6255046090968⟩,⟨false,6256603786017⟩⟩, [
        ⟨⟨false,6231371804973⟩,⟨false,6232945467188⟩⟩,
        ⟨⟨true,498713095174⟩,⟨true,498245902511⟩⟩,
        ⟨⟨false,47180053516⟩,⟨false,47247654270⟩⟩, ⟨⟨true,4651119373⟩,⟨true,4642112851⟩⟩,
        ⟨⟨false,473577468⟩,⟨false,474734593⟩⟩, ⟨⟨true,49473064⟩,⟨true,49326980⟩⟩,
        ⟨⟨false,5224478⟩,⟨false,5243064⟩⟩, ⟨⟨true,562799⟩,⟨true,560078⟩⟩,
        ⟨⟨false,60498⟩,⟨false,61272⟩⟩, ⟨⟨true,6936⟩,⟨true,6375⟩⟩,
        ⟨⟨false,529⟩,⟨false,1060⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6255046090968⟩,⟨false,6256603786017⟩⟩,
        ⟨⟨true,501042520500⟩,⟨true,500575464895⟩⟩,
        ⟨⟨false,47417726485⟩,⟨false,47485448008⟩⟩, ⟨⟨true,4675902768⟩,⟨true,4666870071⟩⟩,
        ⟨⟨false,476199850⟩,⟨false,477361194⟩⟩, ⟨⟨true,49754922⟩,⟨true,49608226⟩⟩,
        ⟨⟨false,5254957⟩,⟨false,5273622⟩⟩, ⟨⟨true,566140⟩,⟨true,563408⟩⟩,
        ⟨⟨false,60863⟩,⟨false,61642⟩⟩, ⟨⟨true,6971⟩,⟨true,6416⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6290469120510⟩,⟨false,6292033552879⟩⟩, [
        ⟨⟨false,6266747787585⟩,⟨false,6268328271280⟩⟩,
        ⟨⟨true,496897575864⟩,⟨true,496428349990⟩⟩,
        ⟨⟨false,47273901433⟩,⟨false,47341697371⟩⟩, ⟨⟨true,4646233197⟩,⟨true,4637212095⟩⟩,
        ⟨⟨false,473833639⟩,⟨false,474991804⟩⟩, ⟨⟨true,49459564⟩,⟨true,49313367⟩⟩,
        ⟨⟨false,5225175⟩,⟨false,5243810⟩⟩, ⟨⟨true,562784⟩,⟨true,560015⟩⟩,
        ⟨⟨false,60482⟩,⟨false,61304⟩⟩, ⟨⟨true,6952⟩,⟨true,6343⟩⟩,
        ⟨⟨false,513⟩,⟨false,1092⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6290469120510⟩,⟨false,6292033552879⟩⟩,
        ⟨⟨true,499224551799⟩,⟨true,498755464913⟩⟩,
        ⟨⟨false,47511702835⟩,⟨false,47579619546⟩⟩, ⟨⟨true,4671009812⟩,⟨true,4661962528⟩⟩,
        ⟨⟨false,476456382⟩,⟨false,477618765⟩⟩, ⟨⟨true,49741402⟩,⟨true,49594593⟩⟩,
        ⟨⟨false,5255654⟩,⟨false,5274370⟩⟩, ⟨⟨true,566125⟩,⟨true,563345⟩⟩,
        ⟨⟨false,60847⟩,⟨false,61674⟩⟩, ⟨⟨true,6987⟩,⟨true,6384⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6314033111940⟩,⟨false,6315603038453⟩⟩, [
        ⟨⟨false,6290259300122⟩,⟨false,6291845346780⟩⟩,
        ⟨⟨true,495332114947⟩,⟨true,494861438806⟩⟩,
        ⟨⟨false,47378583508⟩,⟨false,47446555611⟩⟩, ⟨⟨true,4639202698⟩,⟨true,4630164683⟩⟩,
        ⟨⟨false,474307827⟩,⟨false,475467498⟩⟩, ⟨⟨true,49427468⟩,⟨true,49281101⟩⟩,
        ⟨⟨false,5227337⟩,⟨false,5246027⟩⟩, ⟨⟨true,562660⟩,⟨true,559840⟩⟩,
        ⟨⟨false,60468⟩,⟨false,61338⟩⟩, ⟨⟨true,6968⟩,⟨true,6311⟩⟩,
        ⟨⟨false,497⟩,⟨false,1124⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6314033111940⟩,⟨false,6315603038453⟩⟩,
        ⟨⟨true,497655566467⟩,⟨true,497185031142⟩⟩,
        ⟨⟨false,47616622631⟩,⟨false,47684715550⟩⟩, ⟨⟨true,4663963209⟩,⟨true,4654899001⟩⟩,
        ⟨⟨false,476931662⟩,⟨false,478095557⟩⟩, ⟨⟨true,49709229⟩,⟨true,49562253⟩⟩,
        ⟨⟨false,5257820⟩,⟨false,5276597⟩⟩, ⟨⟨true,565999⟩,⟨true,563170⟩⟩,
        ⟨⟨false,60833⟩,⟨false,61708⟩⟩, ⟨⟨true,7003⟩,⟨true,6352⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6329578473780⟩,⟨false,6331152697518⟩⟩, [
        ⟨⟨false,6305752389442⟩,⟨false,6307342785064⟩⟩,
        ⟨⟨true,494063100004⟩,⟨true,493591373975⟩⟩,
        ⟨⟨false,47482823795⟩,⟨false,47550946342⟩⟩, ⟨⟨true,4630615294⟩,⟨true,4621559719⟩⟩,
        ⟨⟨false,475017297⟩,⟨false,476178856⟩⟩, ⟨⟨true,49368705⟩,⟨true,49222104⟩⟩,
        ⟨⟨false,5232197⟩,⟨false,5250954⟩⟩, ⟨⟨true,562276⟩,⟨true,559406⟩⟩,
        ⟨⟨false,60478⟩,⟨false,61396⟩⟩, ⟨⟨true,6984⟩,⟨true,6279⟩⟩,
        ⟨⟨false,481⟩,⟨false,1156⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6329578473780⟩,⟨false,6331152697518⟩⟩,
        ⟨⟨true,496382245217⟩,⟨true,495910661701⟩⟩,
        ⟨⟨false,47721218698⟩,⟨false,47789462141⟩⟩, ⟨⟨true,4655346325⟩,⟨true,4646264536⟩⟩,
        ⟨⟨false,477643582⟩,⟨false,478809369⟩⟩, ⟨⟨true,49650262⟩,⟨true,49503055⟩⟩,
        ⟨⟨false,5262697⟩,⟨false,5281539⟩⟩, ⟨⟨true,565613⟩,⟨true,562735⟩⟩,
        ⟨⟨false,60843⟩,⟨false,61767⟩⟩, ⟨⟨true,7019⟩,⟨true,6320⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6339748958183⟩,⟨false,6341326436627⟩⟩, [
        ⟨⟨false,6315874699471⟩,⟨false,6317468386109⟩⟩,
        ⟨⟨true,493078232859⟩,⟨true,492605733339⟩⟩,
        ⟨⟨false,47578844076⟩,⟨false,47647090498⟩⟩, ⟨⟨true,4621234422⟩,⟨true,4612161897⟩⟩,
        ⟨⟨false,475935673⟩,⟨false,477099363⟩⟩, ⟨⟨true,49278630⟩,⟨true,49131733⟩⟩,
        ⟨⟨false,5241030⟩,⟨false,5259864⟩⟩, ⟨⟨true,561427⟩,⟨true,558508⟩⟩,
        ⟨⟨false,60539⟩,⟨false,61506⟩⟩, ⟨⟨true,7000⟩,⟨true,6247⟩⟩,
        ⟨⟨false,465⟩,⟨false,1188⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6339748958183⟩,⟨false,6341326436627⟩⟩,
        ⟨⟨true,495392671488⟩,⟨true,494920315714⟩⟩,
        ⟨⟨false,47817699740⟩,⟨false,47886067194⟩⟩, ⟨⟨true,4645920250⟩,⟨true,4636821478⟩⟩,
        ⟨⟨false,478566400⟩,⟨false,479734326⟩⟩, ⟨⟨true,49559752⟩,⟨true,49412248⟩⟩,
        ⟨⟨false,5271572⟩,⟨false,5290492⟩⟩, ⟨⟨true,564760⟩,⟨true,561833⟩⟩,
        ⟨⟨false,60905⟩,⟨false,61878⟩⟩, ⟨⟨true,7035⟩,⟨true,6288⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6346347853875⟩,⟨false,6347927733716⟩⟩, [
        ⟨⟨false,6322431684238⟩,⟨false,6324027796105⟩⟩,
        ⟨⟨true,492338951495⟩,⟨true,491865884619⟩⟩,
        ⟨⟨false,47662324275⟩,⟨false,47730669939⟩⟩, ⟨⟨true,4611793279⟩,⟨true,4602705254⟩⟩,
        ⟨⟨false,477005060⟩,⟨false,478171013⟩⟩, ⟨⟨true,49157331⟩,⟨true,49010085⟩⟩,
        ⟨⟨false,5254790⟩,⟨false,5273713⟩⟩, ⟨⟨true,559883⟩,⟨true,556909⟩⟩,
        ⟨⟨false,60693⟩,⟨false,61709⟩⟩, ⟨⟨true,7004⟩,⟨true,6203⟩⟩,
        ⟨⟨false,449⟩,⟨false,1220⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6346347853875⟩,⟨false,6347927733716⟩⟩,
        ⟨⟨true,494648650112⟩,⟨true,494175727679⟩⟩,
        ⟨⟨false,47901716841⟩,⟨false,47970183712⟩⟩, ⟨⟨true,4636418195⟩,⟨true,4627303879⟩⟩,
        ⟨⟨false,479642707⟩,⟨false,480812906⟩⟩, ⟨⟨true,49437667⟩,⟨true,49289810⟩⟩,
        ⟨⟨false,5285422⟩,⟨false,5304432⟩⟩, ⟨⟨true,563205⟩,⟨true,560227⟩⟩,
        ⟨⟨false,61061⟩,⟨false,62082⟩⟩, ⟨⟨true,7038⟩,⟨true,6243⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5329294574552⟩,⟨false,5335713711739⟩⟩, [
        ⟨⟨false,5296871907515⟩,⟨false,5303295532191⟩⟩,
        ⟨⟨true,585509079350⟩,⟨true,584357378539⟩⟩,
        ⟨⟨false,64553904711⟩,⟨false,64730760236⟩⟩, ⟨⟨true,7165908534⟩,⟨true,7140778954⟩⟩,
        ⟨⟨false,790935490⟩,⟨false,794344063⟩⟩, ⟨⟨true,88168918⟩,⟨true,87720560⟩⟩,
        ⟨⟨false,9741320⟩,⟨false,9799053⟩⟩, ⟨⟨true,1090466⟩,⟨true,1083118⟩⟩,
        ⟨⟨false,120564⟩,⟨false,121516⟩⟩, ⟨⟨true,13575⟩,⟨true,13418⟩⟩,
        ⟨⟨false,1474⟩,⟨false,1540⟩⟩, ⟨⟨true,196⟩,⟨true,141⟩⟩], [
        ⟨⟨false,5329294574552⟩,⟨false,5335713711739⟩⟩,
        ⟨⟨true,589097908827⟩,⟨true,587943914722⟩⟩,
        ⟨⟨false,64951164053⟩,⟨false,65128586795⟩⟩, ⟨⟨true,7210065986⟩,⟨true,7184838296⟩⟩,
        ⟨⟨false,795828303⟩,⟨false,799251737⟩⟩, ⟨⟨true,88715053⟩,⟨true,88264594⟩⟩,
        ⟨⟨false,9801885⟩,⟨false,9859906⟩⟩, ⟨⟨true,1097250⟩,⟨true,1089868⟩⟩,
        ⟨⟨false,121316⟩,⟨false,122277⟩⟩, ⟨⟨true,13660⟩,⟨true,13503⟩⟩,
        ⟨⟨false,1484⟩,⟨false,1548⟩⟩, ⟨⟨true,197⟩,⟨true,141⟩⟩, ⟨⟨true,8⟩,⟨false,46⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8699756632971⟩,⟨false,8709735113382⟩⟩, [
        ⟨⟨false,8651744253399⟩,⟨false,8661733317721⟩⟩,
        ⟨⟨true,908623913288⟩,⟨true,906863163173⟩⟩,
        ⟨⟨false,95612226291⟩,⟨false,95873809001⟩⟩, ⟨⟨true,10172957073⟩,⟨true,10137096268⟩⟩,
        ⟨⟨false,1080507029⟩,⟨false,1085203941⟩⟩, ⟨⟨true,116351388⟩,⟨true,115753559⟩⟩,
        ⟨⟨false,12459713⟩,⟨false,12534417⟩⟩, ⟨⟨true,1356416⟩,⟨true,1347146⟩⟩,
        ⟨⟨false,146233⟩,⟨false,147428⟩⟩, ⟨⟨true,16126⟩,⟨true,15897⟩⟩,
        ⟨⟨false,1693⟩,⟨false,1812⟩⟩, ⟨⟨true,245⟩,⟨true,139⟩⟩], [
        ⟨⟨false,8699756632971⟩,⟨false,8709735113382⟩⟩,
        ⟨⟨true,913717447743⟩,⟨true,911953711135⟩⟩,
        ⟨⟨false,96154838185⟩,⟨false,96417180932⟩⟩, ⟨⟨true,10231217051⟩,⟨true,10195227097⟩⟩,
        ⟨⟨false,1086764393⟩,⟨false,1091480395⟩⟩, ⟨⟨true,117030597⟩,⟨true,116430133⟩⟩,
        ⟨⟨false,12533179⟩,⟨false,12608223⟩⟩, ⟨⟨true,1364463⟩,⟨true,1355151⟩⟩,
        ⟨⟨false,147110⟩,⟨false,148315⟩⟩, ⟨⟨true,16222⟩,⟨true,15994⟩⟩,
        ⟨⟨false,1703⟩,⟨false,1821⟩⟩, ⟨⟨true,246⟩,⟨true,139⟩⟩, ⟨⟨true,24⟩,⟨false,78⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10813020592589⟩,⟨false,10824917179417⟩⟩, [
        ⟨⟨false,10757910087011⟩,⟨false,10769822104875⟩⟩,
        ⟨⟨true,1081343587386⟩,⟨true,1079266964546⟩⟩,
        ⟨⟨false,109759970491⟩,⟨false,110060740386⟩⟩,
        ⟨⟨true,11341142387⟩,⟨true,11300944712⟩⟩, ⟨⟨false,1176481228⟩,⟨false,1181629418⟩⟩,
        ⟨⟨true,124329624⟩,⟨true,123686574⟩⟩, ⟨⟨false,13116937⟩,⟨false,13196090⟩⟩,
        ⟨⟨true,1411428⟩,⟨true,1401700⟩⟩, ⟨⟨false,150754⟩,⟨false,152031⟩⟩,
        ⟨⟨true,16532⟩,⟨true,16250⟩⟩, ⟨⟨false,1698⟩,⟨false,1869⟩⟩, ⟨⟨true,277⟩,⟨true,123⟩⟩], [
        ⟨⟨false,10813020592589⟩,⟨false,10824917179417⟩⟩,
        ⟨⟨true,1087021204676⟩,⟨true,1084941436029⟩⟩,
        ⟨⟨false,110350734703⟩,⟨false,110652324673⟩⟩,
        ⟨⟨true,11403391479⟩,⟨true,11363055743⟩⟩, ⟨⟨false,1183068352⟩,⟨false,1188236696⟩⟩,
        ⟨⟨true,125036333⟩,⟨true,124390530⟩⟩, ⟨⟨false,13192682⟩,⟨false,13272185⟩⟩,
        ⟨⟨true,1419668⟩,⟨true,1409897⟩⟩, ⟨⟨false,151643⟩,⟨false,152933⟩⟩,
        ⟨⟨true,16630⟩,⟨true,16348⟩⟩, ⟨⟨false,1708⟩,⟨false,1878⟩⟩, ⟨⟨true,278⟩,⟨true,123⟩⟩,
        ⟨⟨true,40⟩,⟨false,110⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12126619071796⟩,⟨false,12139513117402⟩⟩, [
        ⟨⟨false,12068502370590⟩,⟨false,12081414985720⟩⟩,
        ⟨⟨true,1169969342913⟩,⟨true,1167731588940⟩⟩,
        ⟨⟨false,115753543502⟩,⟨false,116071728813⟩⟩,
        ⟨⟨true,11750329895⟩,⟨true,11708495238⟩⟩, ⟨⟨false,1204292191⟩,⟨false,1209583761⟩⟩,
        ⟨⟨true,126246019⟩,⟨true,125590897⟩⟩, ⟨⟨false,13247754⟩,⟨false,13327922⟩⟩,
        ⟨⟨true,1420543⟩,⟨true,1410697⟩⟩, ⟨⟨false,151354⟩,⟨false,152685⟩⟩,
        ⟨⟨true,16600⟩,⟨true,16268⟩⟩, ⟨⟨false,1682⟩,⟨false,1901⟩⟩, ⟨⟨true,309⟩,⟨true,107⟩⟩], [
        ⟨⟨false,12126619071796⟩,⟨false,12139513117402⟩⟩,
        ⟨⟨true,1175851390314⟩,⟨true,1173610476629⟩⟩,
        ⟨⟨false,116358257023⟩,⟨false,116677279228⟩⟩,
        ⟨⟨true,11813536426⟩,⟨true,11771561451⟩⟩, ⟨⟨false,1210944938⟩,⟨false,1216256897⟩⟩,
        ⟨⟨true,126957273⟩,⟨true,126299375⟩⟩, ⟨⟨false,13323812⟩,⟨false,13404332⟩⟩,
        ⟨⟨true,1428805⟩,⟨true,1418918⟩⟩, ⟨⟨false,152245⟩,⟨false,153589⟩⟩,
        ⟨⟨true,16698⟩,⟨true,16366⟩⟩, ⟨⟨false,1692⟩,⟨false,1910⟩⟩, ⟨⟨true,310⟩,⟨true,107⟩⟩,
        ⟨⟨true,56⟩,⟨false,142⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12936117692198⟩,⟨false,12949506411212⟩⟩, [
        ⟨⟨false,12876852621190⟩,⟨false,12890261652056⟩⟩,
        ⟨⟨true,1212941392099⟩,⟨true,1210622673659⟩⟩,
        ⟨⟨false,118043211414⟩,⟨false,118368726913⟩⟩,
        ⟨⟨true,11873841307⟩,⟨true,11831446491⟩⟩, ⟨⟨false,1210931925⟩,⟨false,1216263038⟩⟩,
        ⟨⟨true,126609213⟩,⟨true,125951391⟩⟩, ⟨⟨false,13267412⟩,⟨false,13347789⟩⟩,
        ⟨⟨true,1421657⟩,⟨true,1411754⟩⟩, ⟨⟨false,151390⟩,⟨false,152770⟩⟩,
        ⟨⟨true,16632⟩,⟨true,16252⟩⟩, ⟨⟨false,1666⟩,⟨false,1933⟩⟩, ⟨⟨true,341⟩,⟨true,91⟩⟩], [
        ⟨⟨false,12936117692198⟩,⟨false,12949506411212⟩⟩,
        ⟨⟨true,1218885095468⟩,⟨true,1216563226968⟩⟩,
        ⟨⟨false,118651255078⟩,⟨false,118977611615⟩⟩,
        ⟨⟨true,11937229138⟩,⟨true,11894693518⟩⟩, ⟨⟨false,1217594536⟩,⟨false,1222946086⟩⟩,
        ⟨⟨true,127321011⟩,⟨true,126660413⟩⟩, ⟨⟨false,13343500⟩,⟨false,13424227⟩⟩,
        ⟨⟨true,1429921⟩,⟨true,1419975⟩⟩, ⟨⟨false,152282⟩,⟨false,153674⟩⟩,
        ⟨⟨true,16730⟩,⟨true,16350⟩⟩, ⟨⟨false,1676⟩,⟨false,1942⟩⟩, ⟨⟨true,342⟩,⟨true,91⟩⟩,
        ⟨⟨true,72⟩,⟨false,174⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13430672209713⟩,⟨false,13444289863083⟩⟩, [
        ⟨⟨false,13371034609914⟩,⟨false,13384673401817⟩⟩,
        ⟨⟨true,1232026461737⟩,⟨true,1229667408148⟩⟩,
        ⟨⟨false,118785725130⟩,⟨false,119114090716⟩⟩,
        ⟨⟨true,11903275113⟩,⟨true,11860715578⟩⟩, ⟨⟨false,1212097599⟩,⟨false,1217437471⟩⟩,
        ⟨⟨true,126656541⟩,⟨true,125998246⟩⟩, ⟨⟨false,13269290⟩,⟨false,13349734⟩⟩,
        ⟨⟨true,1421759⟩,⟨true,1411807⟩⟩, ⟨⟨false,151374⟩,⟨false,152802⟩⟩,
        ⟨⟨true,16664⟩,⟨true,16236⟩⟩, ⟨⟨false,1650⟩,⟨false,1965⟩⟩, ⟨⟨true,373⟩,⟨true,75⟩⟩], [
        ⟨⟨false,13430672209713⟩,⟨false,13444289863083⟩⟩,
        ⟨⟨true,1237984843708⟩,⟨true,1235622645995⟩⟩,
        ⟨⟨false,119394353628⟩,⟨false,119723561113⟩⟩,
        ⟨⟨true,11966686540⟩,⟨true,11923986117⟩⟩, ⟨⟨false,1218761162⟩,⟨false,1224121477⟩⟩,
        ⟨⟨true,127368377⟩,⟨true,126707305⟩⟩, ⟨⟨false,13345379⟩,⟨false,13426173⟩⟩,
        ⟨⟨true,1430023⟩,⟨true,1420028⟩⟩, ⟨⟨false,152266⟩,⟨false,153706⟩⟩,
        ⟨⟨true,16762⟩,⟨true,16334⟩⟩, ⟨⟨false,1660⟩,⟨false,1974⟩⟩, ⟨⟨true,374⟩,⟨true,75⟩⟩,
        ⟨⟨true,88⟩,⟨false,206⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13730213583228⟩,⟨false,13743925533808⟩⟩, [
        ⟨⟨false,13670487181924⟩,⟨false,13684220582631⟩⟩,
        ⟨⟨true,1239213634346⟩,⟨true,1236834411257⟩⟩,
        ⟨⟨false,118962507018⟩,⟨false,119291833483⟩⟩,
        ⟨⟨true,11907790098⟩,⟨true,11865193898⟩⟩, ⟨⟨false,1212213670⟩,⟨false,1217554856⟩⟩,
        ⟨⟨true,126659671⟩,⟨true,126001295⟩⟩, ⟨⟨false,13269349⟩,⟨false,13349842⟩⟩,
        ⟨⟨true,1421791⟩,⟨true,1411791⟩⟩, ⟨⟨false,151358⟩,⟨false,152834⟩⟩,
        ⟨⟨true,16696⟩,⟨true,16220⟩⟩, ⟨⟨false,1634⟩,⟨false,1997⟩⟩, ⟨⟨true,405⟩,⟨true,59⟩⟩], [
        ⟨⟨false,13730213583228⟩,⟨false,13743925533808⟩⟩,
        ⟨⟨true,1245174264310⟩,⟨true,1242791898517⟩⟩,
        ⟨⟨false,119571193824⟩,⟨false,119901362320⟩⟩,
        ⟨⟨true,11971203076⟩,⟨true,11928465977⟩⟩, ⟨⟨false,1218877276⟩,⟨false,1224238903⟩⟩,
        ⟨⟨true,127371510⟩,⟨true,126710356⟩⟩, ⟨⟨false,13345438⟩,⟨false,13426281⟩⟩,
        ⟨⟨true,1430055⟩,⟨true,1420012⟩⟩, ⟨⟨false,152250⟩,⟨false,153738⟩⟩,
        ⟨⟨true,16794⟩,⟨true,16318⟩⟩, ⟨⟨false,1644⟩,⟨false,2006⟩⟩, ⟨⟨true,406⟩,⟨true,59⟩⟩,
        ⟨⟨true,104⟩,⟨false,238⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13910077498373⟩,⟨false,13923819445081⟩⟩, [
        ⟨⟨false,13850341726496⟩,⟨false,13864105186975⟩⟩,
        ⟨⟨true,1240887211687⟩,⟨true,1238497666335⟩⟩,
        ⟨⟨false,118981074839⟩,⟨false,119310619232⟩⟩,
        ⟨⟨true,11908022292⟩,⟨true,11865422066⟩⟩, ⟨⟨false,1212216614⟩,⟨false,1217557908⟩⟩,
        ⟨⟨true,126659738⟩,⟨true,126001314⟩⟩, ⟨⟨false,13269333⟩,⟨false,13349874⟩⟩,
        ⟨⟨true,1421823⟩,⟨true,1411775⟩⟩, ⟨⟨false,151342⟩,⟨false,152866⟩⟩,
        ⟨⟨true,16728⟩,⟨true,16204⟩⟩, ⟨⟨false,1618⟩,⟨false,2029⟩⟩, ⟨⟨true,437⟩,⟨true,43⟩⟩], [
        ⟨⟨false,13910077498373⟩,⟨false,13923819445081⟩⟩,
        ⟨⟨true,1246847956754⟩,⟨true,1244455268682⟩⟩,
        ⟨⟨false,119589763136⟩,⟨false,119920149575⟩⟩,
        ⟨⟨true,11971435289⟩,⟨true,11928694166⟩⟩, ⟨⟨false,1218880220⟩,⟨false,1224241956⟩⟩,
        ⟨⟨true,127371577⟩,⟨true,126710375⟩⟩, ⟨⟨false,13345422⟩,⟨false,13426313⟩⟩,
        ⟨⟨true,1430087⟩,⟨true,1419996⟩⟩, ⟨⟨false,152234⟩,⟨false,153770⟩⟩,
        ⟨⟨true,16826⟩,⟨true,16302⟩⟩, ⟨⟨false,1628⟩,⟨false,2038⟩⟩, ⟨⟨true,438⟩,⟨true,43⟩⟩,
        ⟨⟨true,120⟩,⟨false,270⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14017142060900⟩,⟨false,14030900863966⟩⟩, [
        ⟨⟨false,13957403697509⟩,⟨false,13971184040486⟩⟩,
        ⟨⟨true,1240301999555⟩,⟨true,1237906508971⟩⟩,
        ⟨⟨false,118986195153⟩,⟨false,119315812476⟩⟩,
        ⟨⟨true,11907971833⟩,⟨true,11865370551⟩⟩, ⟨⟨false,1212217129⟩,⟨false,1217558483⟩⟩,
        ⟨⟨true,126659753⟩,⟨true,126001279⟩⟩, ⟨⟨false,13269317⟩,⟨false,13349906⟩⟩,
        ⟨⟨true,1421840⟩,⟨true,1411744⟩⟩, ⟨⟨false,151326⟩,⟨false,152898⟩⟩,
        ⟨⟨true,16745⟩,⟨true,16173⟩⟩, ⟨⟨false,1602⟩,⟨false,2061⟩⟩, ⟨⟨true,454⟩,⟨true,12⟩⟩], [
        ⟨⟨false,14017142060900⟩,⟨false,14030900863966⟩⟩,
        ⟨⟨true,1246262719015⟩,⟨true,1243864085935⟩⟩,
        ⟨⟨false,119594883721⟩,⟨false,119925343094⟩⟩,
        ⟨⟨true,11971384826⟩,⟨true,11928642648⟩⟩, ⟨⟨false,1218880735⟩,⟨false,1224242531⟩⟩,
        ⟨⟨true,127371592⟩,⟨true,126710340⟩⟩, ⟨⟨false,13345406⟩,⟨false,13426345⟩⟩,
        ⟨⟨true,1430104⟩,⟨true,1419965⟩⟩, ⟨⟨false,152218⟩,⟨false,153802⟩⟩,
        ⟨⟨true,16843⟩,⟨true,16271⟩⟩, ⟨⟨false,1612⟩,⟨false,2070⟩⟩, ⟨⟨true,455⟩,⟨true,12⟩⟩,
        ⟨⟨true,136⟩,⟨false,302⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14080318574942⟩,⟨false,14094097322173⟩⟩, [
        ⟨⟨false,14020566529704⟩,⟨false,14034366884939⟩⟩,
        ⟨⟨true,1239018830274⟩,⟨true,1236619385061⟩⟩,
        ⟨⟨false,119013412417⟩,⟨false,119343179556⟩⟩,
        ⟨⟨true,11907371451⟩,⟨true,11864765254⟩⟩, ⟨⟨false,1212230821⟩,⟨false,1217572356⟩⟩,
        ⟨⟨true,126659455⟩,⟨true,126000930⟩⟩, ⟨⟨false,13269304⟩,⟨false,13349941⟩⟩,
        ⟨⟨true,1421856⟩,⟨true,1411712⟩⟩, ⟨⟨false,151310⟩,⟨false,152930⟩⟩,
        ⟨⟨true,16761⟩,⟨true,16141⟩⟩, ⟨⟨false,1586⟩,⟨false,2093⟩⟩, ⟨⟨true,470⟩,⟨false,20⟩⟩], [
        ⟨⟨false,14080318574942⟩,⟨false,14094097322173⟩⟩,
        ⟨⟨true,1244979247885⟩,⟨true,1242576660960⟩⟩,
        ⟨⟨false,119622107882⟩,⟨false,119952717066⟩⟩,
        ⟨⟨true,11970784284⟩,⟨true,11928037191⟩⟩, ⟨⟨false,1218894433⟩,⟨false,1224256409⟩⟩,
        ⟨⟨true,127371294⟩,⟨true,126709991⟩⟩, ⟨⟨false,13345393⟩,⟨false,13426380⟩⟩,
        ⟨⟨true,1430120⟩,⟨true,1419933⟩⟩, ⟨⟨false,152202⟩,⟨false,153834⟩⟩,
        ⟨⟨true,16859⟩,⟨true,16239⟩⟩, ⟨⟨false,1596⟩,⟨false,2102⟩⟩, ⟨⟨true,471⟩,⟨false,20⟩⟩,
        ⟨⟨true,152⟩,⟨false,334⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14117276636534⟩,⟨false,14131073066465⟩⟩, [
        ⟨⟨false,14057501226834⟩,⟨false,14071319334065⟩⟩,
        ⟨⟨true,1237717076504⟩,⟨true,1235314883999⟩⟩,
        ⟨⟨false,119059968618⟩,⟨false,119389911482⟩⟩,
        ⟨⟨true,11905682267⟩,⟨true,11863067041⟩⟩, ⟨⟨false,1212292939⟩,⟨false,1217634948⟩⟩,
        ⟨⟨true,126657162⟩,⟨true,125998571⟩⟩, ⟨⟨false,13269369⟩,⟨false,13350055⟩⟩,
        ⟨⟨true,1421872⟩,⟨true,1411680⟩⟩, ⟨⟨false,151294⟩,⟨false,152962⟩⟩,
        ⟨⟨true,16777⟩,⟨true,16109⟩⟩, ⟨⟨false,1570⟩,⟨false,2125⟩⟩, ⟨⟨true,486⟩,⟨false,52⟩⟩], [
        ⟨⟨false,14117276636534⟩,⟨false,14131073066465⟩⟩,
        ⟨⟨true,1243676646454⟩,⟨true,1241271313285⟩⟩,
        ⟨⟨false,119668695273⟩,⟨false,119999480180⟩⟩,
        ⟨⟨true,11969093937⟩,⟨true,11926337813⟩⟩, ⟨⟨false,1218956597⟩,⟨false,1224319045⟩⟩,
        ⟨⟨true,127368999⟩,⟨true,126707632⟩⟩, ⟨⟨false,13345459⟩,⟨false,13426494⟩⟩,
        ⟨⟨true,1430136⟩,⟨true,1419901⟩⟩, ⟨⟨false,152186⟩,⟨false,153866⟩⟩,
        ⟨⟨true,16875⟩,⟨true,16207⟩⟩, ⟨⟨false,1580⟩,⟨false,2134⟩⟩, ⟨⟨true,487⟩,⟨false,52⟩⟩,
        ⟨⟨true,168⟩,⟨false,366⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14138710789421⟩,⟨false,14152521060114⟩⟩, [
        ⟨⟨false,14078908065093⟩,⟨false,14092740066928⟩⟩,
        ⟨⟨true,1236641298795⟩,⟨true,1234237155647⟩⟩,
        ⟨⟨false,119114423930⟩,⟨false,119444535541⟩⟩,
        ⟨⟨true,11902905584⟩,⟨true,11860278332⟩⟩, ⟨⟨false,1212435524⟩,⟨false,1217778359⟩⟩,
        ⟨⟨true,126649810⟩,⟨true,125991122⟩⟩, ⟨⟨false,13269727⟩,⟨false,13350468⟩⟩,
        ⟨⟨true,1421876⟩,⟨true,1411636⟩⟩, ⟨⟨false,151278⟩,⟨false,152994⟩⟩,
        ⟨⟨true,16793⟩,⟨true,16077⟩⟩, ⟨⟨false,1554⟩,⟨false,2157⟩⟩, ⟨⟨true,502⟩,⟨false,84⟩⟩], [
        ⟨⟨false,14138710789421⟩,⟨false,14152521060114⟩⟩,
        ⟨⟨true,1242599476023⟩,⟨true,1240192193114⟩⟩,
        ⟨⟨false,119723222112⟩,⟨false,120054175805⟩⟩,
        ⟨⟨true,11966313554⟩,⟨true,11923545399⟩⟩, ⟨⟨false,1219099376⟩,⟨false,1224462649⟩⟩,
        ⟨⟨true,127361637⟩,⟨true,126700173⟩⟩, ⟨⟨false,13345819⟩,⟨false,13426908⟩⟩,
        ⟨⟨true,1430140⟩,⟨true,1419857⟩⟩, ⟨⟨false,152170⟩,⟨false,153898⟩⟩,
        ⟨⟨true,16891⟩,⟨true,16175⟩⟩, ⟨⟨false,1564⟩,⟨false,2166⟩⟩, ⟨⟨true,503⟩,⟨false,84⟩⟩,
        ⟨⟨true,184⟩,⟨false,398⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14151034658466⟩,⟨false,14164855004362⟩⟩, [
        ⟨⟨false,14091205485296⟩,⟨false,14105047597582⟩⟩,
        ⟨⟨true,1235837770057⟩,⟨true,1233432213642⟩⟩,
        ⟨⟨false,119167155017⟩,⟨false,119497414001⟩⟩,
        ⟨⟨true,11899429969⟩,⟨true,11856789411⟩⟩, ⟨⟨false,1212665597⟩,⟨false,1218009573⟩⟩,
        ⟨⟨true,126634537⟩,⟨true,125975712⟩⟩, ⟨⟨false,13270725⟩,⟨false,13351519⟩⟩,
        ⟨⟨true,1421831⟩,⟨true,1411543⟩⟩, ⟨⟨false,151262⟩,⟨false,153026⟩⟩,
        ⟨⟨true,16809⟩,⟨true,16045⟩⟩, ⟨⟨false,1538⟩,⟨false,2189⟩⟩, ⟨⟨true,518⟩,⟨false,116⟩⟩], [
        ⟨⟨false,14151034658466⟩,⟨false,14164855004362⟩⟩,
        ⟨⟨true,1241794203945⟩,⟨true,1239385508349⟩⟩,
        ⟨⟨false,119776068608⟩,⟨false,120107169755⟩⟩,
        ⟨⟨true,11962830265⟩,⟨true,11920048791⟩⟩, ⟨⟨false,1219329958⟩,⟨false,1224694377⟩⟩,
        ⟨⟨true,127346329⟩,⟨true,126684727⟩⟩, ⟨⟨false,13346819⟩,⟨false,13427962⟩⟩,
        ⟨⟨true,1430095⟩,⟨true,1419764⟩⟩, ⟨⟨false,152154⟩,⟨false,153930⟩⟩,
        ⟨⟨true,16907⟩,⟨true,16143⟩⟩, ⟨⟨false,1548⟩,⟨false,2198⟩⟩, ⟨⟨true,519⟩,⟨false,116⟩⟩,
        ⟨⟨true,200⟩,⟨false,430⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14158059417571⟩,⟨false,14171886745092⟩⟩, [
        ⟨⟨false,14098207410533⟩,⟨false,14112056524035⟩⟩,
        ⟨⟨true,1235274071449⟩,⟨true,1232867496026⟩⟩,
        ⟨⟨false,119212667483⟩,⟨false,119543047757⟩⟩,
        ⟨⟨true,11895744689⟩,⟨true,11853090973⟩⟩, ⟨⟨false,1212964868⟩,⟨false,1218310201⟩⟩,
        ⟨⟨true,126610185⟩,⟨true,125951184⟩⟩, ⟨⟨false,13272694⟩,⟨false,13353546⟩⟩,
        ⟨⟨true,1421693⟩,⟨true,1411357⟩⟩, ⟨⟨false,151250⟩,⟨false,153063⟩⟩,
        ⟨⟨true,16825⟩,⟨true,16013⟩⟩, ⟨⟨false,1522⟩,⟨false,2221⟩⟩, ⟨⟨true,534⟩,⟨false,148⟩⟩], [
        ⟨⟨false,14158059417571⟩,⟨false,14171886745092⟩⟩,
        ⟨⟨true,1241228656346⟩,⟨true,1238818941752⟩⟩,
        ⟨⟨false,119821731226⟩,⟨false,120152953806⟩⟩,
        ⟨⟨true,11959132754⟩,⟨true,11916338101⟩⟩, ⟨⟨false,1219630226⟩,⟨false,1224996006⟩⟩,
        ⟨⟨true,127321895⟩,⟨true,126660116⟩⟩, ⟨⟨false,13348792⟩,⟨false,13429996⟩⟩,
        ⟨⟨true,1429957⟩,⟨true,1419576⟩⟩, ⟨⟨false,152142⟩,⟨false,153967⟩⟩,
        ⟨⟨true,16923⟩,⟨true,16111⟩⟩, ⟨⟨false,1532⟩,⟨false,2230⟩⟩, ⟨⟨true,535⟩,⟨false,148⟩⟩,
        ⟨⟨true,216⟩,⟨false,462⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14162029133283⟩,⟨false,14175861124065⟩⟩, [
        ⟨⟨false,14102158904964⟩,⟨false,14116012690397⟩⟩,
        ⟨⟨true,1234895721594⟩,⟨true,1232488425573⟩⟩,
        ⟨⟨false,119248969015⟩,⟨false,119579445314⟩⟩,
        ⟨⟨true,11892254516⟩,⟨true,11849588740⟩⟩, ⟨⟨false,1213301115⟩,⟨false,1218647906⟩⟩,
        ⟨⟨true,126577743⟩,⟨true,125918531⟩⟩, ⟨⟨false,13275810⟩,⟨false,13356729⟩⟩,
        ⟨⟨true,1421412⟩,⟨true,1411025⟩⟩, ⟨⟨false,151256⟩,⟨false,153117⟩⟩,
        ⟨⟨true,16841⟩,⟨true,15981⟩⟩, ⟨⟨false,1506⟩,⟨false,2253⟩⟩, ⟨⟨true,550⟩,⟨false,180⟩⟩], [
        ⟨⟨false,14162029133283⟩,⟨false,14175861124065⟩⟩,
        ⟨⟨true,1240848554561⟩,⟨true,1238438118881⟩⟩,
        ⟨⟨false,119858201550⟩,⟨false,120189520334⟩⟩,
        ⟨⟨true,11955626282⟩,⟨true,11912819543⟩⟩, ⟨⟨false,1219968051⟩,⟨false,1225335293⟩⟩,
        ⟨⟨true,127289299⟩,⟨true,126627311⟩⟩, ⟨⟨false,13351925⟩,⟨false,13433194⟩⟩,
        ⟨⟨true,1429674⟩,⟨true,1419244⟩⟩, ⟨⟨false,152148⟩,⟨false,154021⟩⟩,
        ⟨⟨true,16939⟩,⟨true,16079⟩⟩, ⟨⟨false,1516⟩,⟨false,2262⟩⟩, ⟨⟨true,551⟩,⟨false,180⟩⟩,
        ⟨⟨true,232⟩,⟨false,494⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14164253113826⟩,⟨false,14178088129414⟩⟩, [
        ⟨⟨false,14104369169356⟩,⟨false,14118225981579⟩⟩,
        ⟨⟨true,1234650233150⟩,⟨true,1232242438657⟩⟩,
        ⟨⟨false,119276277196⟩,⟨false,119606827365⟩⟩,
        ⟨⟨true,11889212053⟩,⟨true,11846535866⟩⟩, ⟨⟨false,1213640600⟩,⟨false,1218988828⟩⟩,
        ⟨⟨true,126539825⟩,⟨true,125880380⟩⟩, ⟨⟨false,13280033⟩,⟨false,13361025⟩⟩,
        ⟨⟨true,1420960⟩,⟨true,1410522⟩⟩, ⟨⟨false,151285⟩,⟨false,153194⟩⟩,
        ⟨⟨true,16857⟩,⟨true,15949⟩⟩, ⟨⟨false,1490⟩,⟨false,2285⟩⟩, ⟨⟨true,566⟩,⟨false,212⟩⟩], [
        ⟨⟨false,14164253113826⟩,⟨false,14178088129414⟩⟩,
        ⟨⟨true,1240601537931⟩,⟨true,1238190602956⟩⟩,
        ⟨⟨false,119885680259⟩,⟨false,120217073124⟩⟩,
        ⟨⟨true,11952564761⟩,⟨true,11909747570⟩⟩, ⟨⟨false,1220309665⟩,⟨false,1225678355⟩⟩,
        ⟨⟨true,127251138⟩,⟨true,126588921⟩⟩, ⟨⟨false,13356175⟩,⟨false,13437517⟩⟩,
        ⟨⟨true,1429218⟩,⟨true,1418738⟩⟩, ⟨⟨false,152177⟩,⟨false,154099⟩⟩,
        ⟨⟨true,16955⟩,⟨true,16047⟩⟩, ⟨⟨false,1500⟩,⟨false,2294⟩⟩, ⟨⟨true,567⟩,⟨false,212⟩⟩,
        ⟨⟨true,248⟩,⟨false,526⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,68719476736⟩,⟨false,78536544841⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,68719476736⟩,⟨false,78536544841⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z59B1
