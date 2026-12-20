import Discharge.CalEarly.P3Z75D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z75B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z75D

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

private def midA : Iv := ⟨⟨false,22640036330533⟩,⟨false,22642074442327⟩⟩
private def halfA : Iv := ⟨⟨false,4013701822970⟩,⟨false,4013765037292⟩⟩
private def midB : Iv := ⟨⟨false,30712896690959⟩,⟨false,30713947354018⟩⟩
private def halfB : Iv := ⟨⟨false,4058107874398⟩,⟨false,4059158537457⟩⟩
private def midDiff : Iv := ⟨⟨true,8072860360430⟩,⟨true,8071872911689⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139544689868⟩,⟨true,4139489526022⟩⟩,
    ⟨⟨false,132027619858⟩,⟨false,132028543427⟩⟩, ⟨⟨false,1177748272⟩,⟨false,1177839110⟩⟩,
    ⟨⟨true,13615767⟩,⟨true,13615640⟩⟩, ⟨⟨true,1045909⟩,⟨true,1045816⟩⟩,
    ⟨⟨false,10910⟩,⟨false,10914⟩⟩, ⟨⟨false,1358⟩,⟨false,1362⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139490811291⟩,⟨false,4139543440464⟩⟩,
    ⟨⟨false,128867818783⟩,⟨false,128903821906⟩⟩, ⟨⟨false,1401248024⟩,⟨false,1401917089⟩⟩,
    ⟨⟨true,11427753⟩,⟨true,11415226⟩⟩, ⟨⟨true,1206827⟩,⟨true,1205567⟩⟩,
    ⟨⟨false,4367⟩,⟨false,4390⟩⟩, ⟨⟨false,1771⟩,⟨false,1779⟩⟩, ⟨⟨false,18⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1828731996468⟩,⟨false,1829333390521⟩⟩, [
        ⟨⟨false,1817256119154⟩,⟨false,1817863425439⟩⟩,
        ⟨⟨true,203838686977⟩,⟨true,203672378766⟩⟩,
        ⟨⟨false,22858372233⟩,⟨false,22888295449⟩⟩, ⟨⟨true,2573575193⟩,⟨true,2568920656⟩⟩,
        ⟨⟨false,289096231⟩,⟨false,289768413⟩⟩, ⟨⟨true,32670023⟩,⟨true,32577192⟩⟩,
        ⟨⟨false,3675832⟩,⟨false,3688296⟩⟩, ⟨⟨true,416947⟩,⟨true,415287⟩⟩,
        ⟨⟨false,46964⟩,⟨false,47209⟩⟩, ⟨⟨true,5371⟩,⟨true,5296⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1828731996468⟩,⟨false,1829333390521⟩⟩,
        ⟨⟨true,205128389360⟩,⟨true,204962096683⟩⟩,
        ⟨⟨false,23003513180⟩,⟨false,23033509144⟩⟩, ⟨⟨true,2589947488⟩,⟨true,2585276196⟩⟩,
        ⟨⟨false,290941721⟩,⟨false,291616776⟩⟩, ⟨⟨true,32878968⟩,⟨true,32785700⟩⟩,
        ⟨⟨false,3699416⟩,⟨false,3711951⟩⟩, ⟨⟨true,419632⟩,⟨true,417955⟩⟩,
        ⟨⟨false,47267⟩,⟨false,47515⟩⟩, ⟨⟨true,5405⟩,⟨true,5333⟩⟩,
        ⟨⟨false,582⟩,⟨false,634⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3160238484707⟩,⟨false,3161227163451⟩⟩, [
        ⟨⟨false,3142423248254⟩,⟨false,3143422101398⟩⟩,
        ⟨⟨true,333227089630⟩,⟨true,332951004329⟩⟩,
        ⟨⟨false,35493458397⟩,⟨false,35541274309⟩⟩, ⟨⟨true,3813179368⟩,⟨true,3806054890⟩⟩,
        ⟨⟨false,410444243⟩,⟨false,411430798⟩⟩, ⟨⟨true,44631966⟩,⟨true,44500973⟩⟩,
        ⟨⟨false,4849494⟩,⟨false,4866476⟩⟩, ⟨⟨true,533206⟩,⟨true,530994⟩⟩,
        ⟨⟨false,58373⟩,⟨false,58718⟩⟩, ⟨⟨true,6531⟩,⟨true,6403⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3160238484707⟩,⟨false,3161227163451⟩⟩,
        ⟨⟨true,335137443372⟩,⟨true,334861430134⟩⟩,
        ⟨⟨false,35699483808⟩,⟨false,35747403110⟩⟩, ⟨⟨true,3835540933⟩,⟨true,3828393051⟩⟩,
        ⟨⟨false,412878617⟩,⟨false,413869062⟩⟩, ⟨⟨true,44899114⟩,⟨true,44767541⟩⟩,
        ⟨⟨false,4878814⟩,⟨false,4895882⟩⟩, ⟨⟨true,536457⟩,⟨true,534228⟩⟩,
        ⟨⟨false,58733⟩,⟨false,59081⟩⟩, ⟨⟨true,6572⟩,⟨true,6444⟩⟩,
        ⟨⟨false,671⟩,⟨false,771⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4121677800334⟩,⟨false,4122909639231⟩⟩, [
        ⟨⟨false,4100546736876⟩,⟨false,4101791638754⟩⟩,
        ⟨⟨true,412791043380⟩,⟨true,412442819010⟩⟩,
        ⟨⟨false,42105460241⟩,⟨false,42163698143⟩⟩, ⟨⟨true,4365790774⟩,⟨true,4357418462⟩⟩,
        ⟨⟨false,456535603⟩,⟨false,457659009⟩⟩, ⟨⟨true,48508641⟩,⟨true,48363351⟩⟩,
        ⟨⟨false,5173910⟩,⟨false,5192367⟩⟩, ⟨⟨true,560679⟩,⟨true,558294⟩⟩,
        ⟨⟨false,60654⟩,⟨false,61058⟩⟩, ⟨⟨true,6752⟩,⟨true,6574⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4121677800334⟩,⟨false,4122909639231⟩⟩,
        ⟨⟨true,414977849804⟩,⟨true,414629747861⟩⟩,
        ⟨⟨false,42334600153⟩,⟨false,42392953569⟩⟩, ⟨⟨true,4390091740⟩,⟨true,4381693601⟩⟩,
        ⟨⟨false,459132680⟩,⟨false,460260299⟩⟩, ⟨⟨true,48789525⟩,⟨true,48643618⟩⟩,
        ⟨⟨false,5204387⟩,⟨false,5222935⟩⟩, ⟨⟨true,564026⟩,⟨true,561625⟩⟩,
        ⟨⟨false,61025⟩,⟨false,61432⟩⟩, ⟨⟨true,6793⟩,⟨true,6616⟩⟩,
        ⟨⟨false,663⟩,⟨false,812⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4810149090397⟩,⟨false,4811528957679⟩⟩, [
        ⟨⟨false,4787405270647⟩,⟨false,4788800037290⟩⟩,
        ⟨⟨true,459755065790⟩,⟨true,459359514477⟩⟩,
        ⟨⟨false,45322368362⟩,⟨false,45386477263⟩⟩, ⟨⟨true,4587777472⟩,⟨true,4578814596⟩⟩,
        ⟨⟨false,471828291⟩,⟨false,473005803⟩⟩, ⟨⟨true,49573432⟩,⟨true,49423415⟩⟩,
        ⟨⟨false,5247630⟩,⟨false,5266515⟩⟩, ⟨⟨true,565880⟩,⟨true,563417⟩⟩,
        ⟨⟨false,60991⟩,⟨false,61447⟩⟩, ⟨⟨true,6801⟩,⟨true,6575⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4810149090397⟩,⟨false,4811528957679⟩⟩,
        ⟨⟨true,462052834577⟩,⟨true,461657438051⟩⟩,
        ⟨⟨false,45559175158⟩,⟨false,45623404025⟩⟩, ⟨⟨true,4612610687⟩,⟨true,4603621205⟩⟩,
        ⟨⟨false,474462339⟩,⟨false,475644149⟩⟩, ⟨⟨true,49856903⟩,⟨true,49706264⟩⟩,
        ⟨⟨false,5278289⟩,⟨false,5297263⟩⟩, ⟨⟨true,569238⟩,⟨true,566761⟩⟩,
        ⟨⟨false,61363⟩,⟨false,61821⟩⟩, ⟨⟨true,6842⟩,⟨true,6617⟩⟩,
        ⟨⟨false,647⟩,⟨false,844⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5299066111632⟩,⟨false,5300532592948⟩⟩, [
        ⟨⟨false,5275615360857⟩,⟨false,5277097821532⟩⟩,
        ⟨⟨true,485942963414⟩,⟨true,485516343981⟩⟩,
        ⟨⟨false,46732528436⟩,⟨false,46799789567⟩⟩, ⟨⟨true,4664517369⟩,⟨true,4655300330⟩⟩,
        ⟨⟨false,476001096⟩,⟨false,477197209⟩⟩, ⟨⟨true,49803669⟩,⟨true,49652331⟩⟩,
        ⟨⟨false,5260239⟩,⟨false,5279243⟩⟩, ⟨⟨true,566610⟩,⟨true,564092⟩⟩,
        ⟨⟨false,61006⟩,⟨false,61510⟩⟩, ⟨⟨true,6833⟩,⟨true,6559⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5299066111632⟩,⟨false,5300532592948⟩⟩,
        ⟨⟨true,488279059067⟩,⟨true,487852610850⟩⟩,
        ⟨⟨false,46971427126⟩,⟨false,47038809697⟩⟩, ⟨⟨true,4689465573⟩,⟨true,4680221703⟩⟩,
        ⟨⟨false,478641473⟩,⟨false,479841904⟩⟩, ⟨⟨true,50087493⟩,⟨true,49935531⟩⟩,
        ⟨⟨false,5290917⟩,⟨false,5310016⟩⟩, ⟨⟨true,569968⟩,⟨true,567438⟩⟩,
        ⟨⟨false,61378⟩,⟨false,61884⟩⟩, ⟨⟨true,6874⟩,⟨true,6601⟩⟩,
        ⟨⟨false,631⟩,⟨false,876⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5643392133347⟩,⟨false,5644906595282⟩⟩, [
        ⟨⟨false,5619678786109⟩,⟨false,5621209796630⟩⟩,
        ⟨⟨true,499305846442⟩,⟨true,498858757325⟩⟩,
        ⟨⟨false,47256159230⟩,⟨false,47324987986⟩⟩, ⟨⟨true,4685396694⟩,⟨true,4676085683⟩⟩,
        ⟨⟨false,476835015⟩,⟨false,478036259⟩⟩, ⟨⟨true,49837739⟩,⟨true,49686109⟩⟩,
        ⟨⟨false,5261599⟩,⟨false,5280661⟩⟩, ⟨⟨true,566691⟩,⟨true,564124⟩⟩,
        ⟨⟨false,60990⟩,⟨false,61542⟩⟩, ⟨⟨true,6865⟩,⟨true,6543⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5643392133347⟩,⟨false,5644906595282⟩⟩,
        ⟨⟨true,501652359334⟩,⟨true,501205447740⟩⟩,
        ⟨⟨false,47495476125⟩,⟨false,47564426739⟩⟩, ⟨⟨true,4710361891⟩,⟨true,4701024003⟩⟩,
        ⟨⟨false,479476084⟩,⟨false,480681649⟩⟩, ⟨⟨true,50121591⟩,⟨true,49969336⟩⟩,
        ⟨⟨false,5292278⟩,⟨false,5311435⟩⟩, ⟨⟨true,570050⟩,⟨true,567470⟩⟩,
        ⟨⟨false,61362⟩,⟨false,61916⟩⟩, ⟨⟨true,6906⟩,⟨true,6585⟩⟩,
        ⟨⟨false,615⟩,⟨false,908⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5883878187633⟩,⟨false,5885417079368⟩⟩, [
        ⟨⟨false,5860093607351⟩,⟨false,5861649294066⟩⟩,
        ⟨⟨true,505068335940⟩,⟨true,504607668013⟩⟩,
        ⟨⟨false,47398019154⟩,⟨false,47467520462⟩⟩, ⟨⟨true,4689022464⟩,⟨true,4679685367⟩⟩,
        ⟨⟨false,476928573⟩,⟨false,478130778⟩⟩, ⟨⟨true,49840274⟩,⟨true,49688571⟩⟩,
        ⟨⟨false,5261642⟩,⟨false,5280752⟩⟩, ⟨⟨true,566723⟩,⟨true,564108⟩⟩,
        ⟨⟨false,60974⟩,⟨false,61574⟩⟩, ⟨⟨true,6897⟩,⟨true,6527⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5883878187633⟩,⟨false,5885417079368⟩⟩,
        ⟨⟨true,507416654780⟩,⟨true,506956165817⟩⟩,
        ⟨⟨false,47637383030⟩,⟨false,47707006285⟩⟩, ⟨⟨true,4713988916⟩,⟨true,4704624933⟩⟩,
        ⟨⟨false,479569677⟩,⟨false,480776201⟩⟩, ⟨⟨true,50124126⟩,⟨true,49971799⟩⟩,
        ⟨⟨false,5292321⟩,⟨false,5311526⟩⟩, ⟨⟨true,570082⟩,⟨true,567454⟩⟩,
        ⟨⟨false,61346⟩,⟨false,61948⟩⟩, ⟨⟨true,6938⟩,⟨true,6569⟩⟩,
        ⟨⟨false,599⟩,⟨false,940⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6050447622538⟩,⟨false,6051997153175⟩⟩, [
        ⟨⟨false,6026654719102⟩,⟨false,6028221102768⟩⟩,
        ⟨⟨true,506572827848⟩,⟨true,506103065196⟩⟩,
        ⟨⟨false,47414512584⟩,⟨false,47484202280⟩⟩, ⟨⟨true,4689227309⟩,⟨true,4679886762⟩⟩,
        ⟨⟨false,476931163⟩,⟨false,478133462⟩⟩, ⟨⟨true,49840337⟩,⟨true,49688585⟩⟩,
        ⟨⟨false,5261626⟩,⟨false,5280784⟩⟩, ⟨⟨true,566755⟩,⟨true,564092⟩⟩,
        ⟨⟨false,60958⟩,⟨false,61606⟩⟩, ⟨⟨true,6929⟩,⟨true,6511⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6050447622538⟩,⟨false,6051997153175⟩⟩,
        ⟨⟨true,508921248246⟩,⟨true,508451664566⟩⟩,
        ⟨⟨false,47653877773⟩,⟨false,47723689425⟩⟩, ⟨⟨true,4714193781⟩,⟨true,4704826342⟩⟩,
        ⟨⟨false,479572267⟩,⟨false,480778885⟩⟩, ⟨⟨true,50124189⟩,⟨true,49971813⟩⟩,
        ⟨⟨false,5292305⟩,⟨false,5311558⟩⟩, ⟨⟨true,570114⟩,⟨true,567438⟩⟩,
        ⟨⟨false,61330⟩,⟨false,61980⟩⟩, ⟨⟨true,6970⟩,⟨true,6553⟩⟩,
        ⟨⟨false,583⟩,⟨false,972⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6164861312311⟩,⟨false,6166418108464⟩⟩, [
        ⟨⟨false,6141065269741⟩,⟨false,6142638948324⟩⟩,
        ⟨⟨true,505889807480⟩,⟨true,505413869696⟩⟩,
        ⟨⟨false,47420719776⟩,⟨false,47490492509⟩⟩, ⟨⟨true,4689163637⟩,⟨true,4679821830⟩⟩,
        ⟨⟨false,476931846⟩,⟨false,478134205⟩⟩, ⟨⟨true,49840350⟩,⟨true,49688550⟩⟩,
        ⟨⟨false,5261610⟩,⟨false,5280816⟩⟩, ⟨⟨true,566772⟩,⟨true,564061⟩⟩,
        ⟨⟨false,60942⟩,⟨false,61638⟩⟩, ⟨⟨true,6946⟩,⟨true,6480⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6164861312311⟩,⟨false,6166418108464⟩⟩,
        ⟨⟨true,508238195585⟩,⟨true,507762437054⟩⟩,
        ⟨⟨false,47660085321⟩,⟨false,47729980009⟩⟩, ⟨⟨true,4714130104⟩,⟨true,4704761405⟩⟩,
        ⟨⟨false,479572950⟩,⟨false,480779628⟩⟩, ⟨⟨true,50124202⟩,⟨true,49971778⟩⟩,
        ⟨⟨false,5292289⟩,⟨false,5311590⟩⟩, ⟨⟨true,570131⟩,⟨true,567407⟩⟩,
        ⟨⟨false,61314⟩,⟨false,62012⟩⟩, ⟨⟨true,6987⟩,⟨true,6522⟩⟩,
        ⟨⟨false,567⟩,⟨false,1004⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6242797080518⟩,⟨false,6244362107104⟩⟩, [
        ⟨⟨false,6218982972935⟩,⟨false,6220564963577⟩⟩,
        ⟨⟨true,504250488384⟩,⟨true,503770294553⟩⟩,
        ⟨⟨false,47456678173⟩,⟨false,47526621235⟩⟩, ⟨⟨true,4688344708⟩,⟨true,4678996956⟩⟩,
        ⟨⟨false,476951108⟩,⟨false,478153682⟩⟩, ⟨⟨true,49839908⟩,⟨true,49688056⟩⟩,
        ⟨⟨false,5261600⟩,⟨false,5280854⟩⟩, ⟨⟨true,566788⟩,⟨true,564029⟩⟩,
        ⟨⟨false,60926⟩,⟨false,61670⟩⟩, ⟨⟨true,6962⟩,⟨true,6448⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6242797080518⟩,⟨false,6244362107104⟩⟩,
        ⟨⟨true,506598464935⟩,⟨true,506118451450⟩⟩,
        ⟨⟨false,47696053404⟩,⟨false,47766118423⟩⟩, ⟨⟨true,4713310942⟩,⟨true,4703936294⟩⟩,
        ⟨⟨false,479592217⟩,⟨false,480799113⟩⟩, ⟨⟨true,50123759⟩,⟨true,49971284⟩⟩,
        ⟨⟨false,5292279⟩,⟨false,5311628⟩⟩, ⟨⟨true,570147⟩,⟨true,567375⟩⟩,
        ⟨⟨false,61298⟩,⟨false,62044⟩⟩, ⟨⟨true,7003⟩,⟨true,6490⟩⟩,
        ⟨⟨false,551⟩,⟨false,1036⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6295444968487⟩,⟨false,6297017787966⟩⟩, [
        ⟨⟨false,6271595826397⟩,⟨false,6273185704686⟩⟩,
        ⟨⟨true,502347241069⟩,⟨true,501864077608⟩⟩,
        ⟨⟨false,47526525910⟩,⟨false,47596672857⟩⟩, ⟨⟨true,4685745209⟩,⟨true,4676386327⟩⟩,
        ⟨⟨false,477049134⟩,⟨false,478252313⟩⟩, ⟨⟨true,49836185⟩,⟨true,49684260⟩⟩,
        ⟨⟨false,5261721⟩,⟨false,5281023⟩⟩, ⟨⟨true,566804⟩,⟨true,563997⟩⟩,
        ⟨⟨false,60910⟩,⟨false,61702⟩⟩, ⟨⟨true,6978⟩,⟨true,6416⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6295444968487⟩,⟨false,6297017787966⟩⟩,
        ⟨⟨true,504693913755⟩,⟨true,504210932374⟩⟩,
        ⟨⟨false,47765950331⟩,⟨false,47836219220⟩⟩, ⟨⟨true,4710709567⟩,⟨true,4701323784⟩⟩,
        ⟨⟨false,479690316⟩,⟨false,480897817⟩⟩, ⟨⟨true,50120034⟩,⟨true,49967485⟩⟩,
        ⟨⟨false,5292400⟩,⟨false,5311797⟩⟩, ⟨⟨true,570163⟩,⟨true,567343⟩⟩,
        ⟨⟨false,61282⟩,⟨false,62076⟩⟩, ⟨⟨true,7019⟩,⟨true,6458⟩⟩,
        ⟨⟨false,535⟩,⟨false,1068⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6330715368886⟩,⟨false,6332294915969⟩⟩, [
        ⟨⟨false,6306819279410⟩,⟨false,6308415972733⟩⟩,
        ⟨⟨true,500537614310⟩,⟨true,500052356690⟩⟩,
        ⟨⟨false,47620168203⟩,⟨false,47690516866⟩⟩, ⟨⟨true,4680864634⟩,⟨true,4671490652⟩⟩,
        ⟨⟨false,477305278⟩,⟨false,478509532⟩⟩, ⟨⟨true,49822671⟩,⟨true,49670631⟩⟩,
        ⟨⟨false,5262418⟩,⟨false,5281771⟩⟩, ⟨⟨true,566789⟩,⟨true,563934⟩⟩,
        ⟨⟨false,60894⟩,⟨false,61734⟩⟩, ⟨⟨true,6994⟩,⟨true,6384⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6330715368886⟩,⟨false,6332294915969⟩⟩,
        ⟨⟨true,502881840233⟩,⟨true,502396766704⟩⟩,
        ⟨⟨false,47859721052⟩,⟨false,47930191664⟩⟩, ⟨⟨true,4705822206⟩,⟨true,4696421317⟩⟩,
        ⟨⟨false,479946819⟩,⟨false,481155396⟩⟩, ⟨⟨true,50106500⟩,⟨true,49953838⟩⟩,
        ⟨⟨false,5293097⟩,⟨false,5312546⟩⟩, ⟨⟨true,570148⟩,⟨true,567280⟩⟩,
        ⟨⟨false,61266⟩,⟨false,62108⟩⟩, ⟨⟨true,7035⟩,⟨true,6426⟩⟩,
        ⟨⟨false,519⟩,⟨false,1100⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6354148219745⟩,⟨false,6355733244945⟩⟩, [
        ⟨⟨false,6330199848620⟩,⟨false,6331802091599⟩⟩,
        ⟨⟨true,498979496821⟩,⟨true,498492750531⟩⟩,
        ⟨⟨false,47724450636⟩,⟨false,47794980819⟩⟩, ⟨⟨true,4673854872⟩,⟨true,4664463417⟩⟩,
        ⟨⟨false,477778476⟩,⟨false,478984290⟩⟩, ⟨⟨true,49790615⟩,⟨true,49638399⟩⟩,
        ⟨⟨false,5264579⟩,⟨false,5283988⟩⟩, ⟨⟨true,566665⟩,⟨true,563759⟩⟩,
        ⟨⟨false,60880⟩,⟨false,61768⟩⟩, ⟨⟨true,7010⟩,⟨true,6352⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6354148219745⟩,⟨false,6355733244945⟩⟩,
        ⟨⟨true,501320208520⟩,⟨true,500833648234⟩⟩,
        ⟨⟨false,47964240729⟩,⟨false,48034892895⟩⟩, ⟨⟨true,4698796358⟩,⟨true,4689377986⟩⟩,
        ⟨⟨false,480421110⟩,⟨false,481631249⟩⟩, ⟨⟨true,50074367⟩,⟨true,49921532⟩⟩,
        ⟨⟨false,5295262⟩,⟨false,5314771⟩⟩, ⟨⟨true,570021⟩,⟨true,567105⟩⟩,
        ⟨⟨false,61252⟩,⟨false,62142⟩⟩, ⟨⟨true,7051⟩,⟨true,6394⟩⟩,
        ⟨⟨false,503⟩,⟨false,1132⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6369587433087⟩,⟨false,6371176736900⟩⟩, [
        ⟨⟨false,6345587064564⟩,⟨false,6347193640022⟩⟩,
        ⟨⟨true,497718187031⟩,⟨true,497230366765⟩⟩,
        ⟨⟨false,47828137162⟩,⟨false,47898821899⟩⟩, ⟨⟨true,4665306586⟩,⟨true,4655897051⟩⟩,
        ⟨⟨false,478485249⟩,⟨false,479693010⟩⟩, ⟨⟨true,49732033⟩,⟨true,49579575⟩⟩,
        ⟨⟨false,5269427⟩,⟨false,5288905⟩⟩, ⟨⟨true,566283⟩,⟨true,563325⟩⟩,
        ⟨⟨false,60890⟩,⟨false,61826⟩⟩, ⟨⟨true,7026⟩,⟨true,6320⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6369587433087⟩,⟨false,6371176736900⟩⟩,
        ⟨⟨true,500054611831⟩,⟨true,499566979351⟩⟩,
        ⟨⟨false,48068281699⟩,⟨false,48139088499⟩⟩, ⟨⟨true,4690218682⟩,⟨true,4680782204⟩⟩,
        ⟨⟨false,481130329⟩,⟨false,482342418⟩⟩, ⟨⟨true,50015581⟩,⟨true,49862504⟩⟩,
        ⟨⟨false,5300128⟩,⟨false,5319704⟩⟩, ⟨⟨true,569635⟩,⟨true,566670⟩⟩,
        ⟨⟨false,61262⟩,⟨false,62201⟩⟩, ⟨⟨true,7067⟩,⟨true,6362⟩⟩,
        ⟨⟨false,487⟩,⟨false,1164⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6379675559343⟩,⟨false,6381268099271⟩⟩, [
        ⟨⟨false,6355627339068⟩,⟨false,6357237188564⟩⟩,
        ⟨⟨true,496740628870⟩,⟨true,496252020649⟩⟩,
        ⟨⟨false,47923510324⟩,⟨false,47994321927⟩⟩, ⟨⟨true,4655982551⟩,⟨true,4646555613⟩⟩,
        ⟨⟨false,479398683⟩,⟨false,480608638⟩⟩, ⟨⟨true,49642386⟩,⟨true,49489623⟩⟩,
        ⟨⟨false,5278223⟩,⟨false,5297781⟩⟩, ⟨⟨true,565436⟩,⟨true,562428⟩⟩,
        ⟨⟨false,60951⟩,⟨false,61936⟩⟩, ⟨⟨true,7042⟩,⟨true,6288⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6379675559343⟩,⟨false,6381268099271⟩⟩,
        ⟨⟨true,499072375399⟩,⟨true,498583956288⟩⟩,
        ⟨⟨false,48164113167⟩,⟨false,48235046962⟩⟩, ⟨⟨true,4680849655⟩,⟨true,4671395739⟩⟩,
        ⟨⟨false,482048189⟩,⟨false,483262479⟩⟩, ⟨⟨true,49925497⟩,⟨true,49772115⟩⟩,
        ⟨⟨false,5308968⟩,⟨false,5328621⟩⟩, ⟨⟨true,568786⟩,⟨true,565769⟩⟩,
        ⟨⟨false,61324⟩,⟨false,62311⟩⟩, ⟨⟨true,7083⟩,⟨true,6330⟩⟩,
        ⟨⟨false,471⟩,⟨false,1196⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6386212599445⟩,⟨false,6387807523788⟩⟩, [
        ⟨⟨false,6362122807333⟩,⟨false,6363735066273⟩⟩,
        ⟨⟨true,496007819850⟩,⟨true,495518635971⟩⟩,
        ⟨⟨false,48006311947⟩,⟨false,48077224864⟩⟩, ⟨⟨true,4646612248⟩,⟨true,4637169440⟩⟩,
        ⟨⟨false,480460716⟩,⟨false,481672990⟩⟩, ⟨⟨true,49521845⟩,⟨true,49368727⟩⟩,
        ⟨⟨false,5291906⟩,⟨false,5311552⟩⟩, ⟨⟨true,563900⟩,⟨true,560839⟩⟩,
        ⟨⟨false,61105⟩,⟨false,62138⟩⟩, ⟨⟨true,7046⟩,⟨true,6244⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6386212599445⟩,⟨false,6387807523788⟩⟩,
        ⟨⟨true,498334861748⟩,⟨true,497845867759⟩⟩,
        ⟨⟨false,48247448017⟩,⟨false,48318483303⟩⟩, ⟨⟨true,4671418820⟩,⟨true,4661948984⟩⟩,
        ⟨⟨false,483117102⟩,⟨false,484333721⟩⟩, ⟨⟨true,49804174⟩,⟨true,49650434⟩⟩,
        ⟨⟨false,5322740⟩,⟨false,5342484⟩⟩, ⟨⟨true,567239⟩,⟨true,564167⟩⟩,
        ⟨⟨false,61479⟩,⟨false,62515⟩⟩, ⟨⟨true,7087⟩,⟨true,6285⟩⟩,
        ⟨⟨false,455⟩,⟨false,1228⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5207489311161⟩,⟨false,5213760920357⟩⟩, [
        ⟨⟨false,5176318147293⟩,⟨false,5182594502608⟩⟩,
        ⟨⟨true,567540938688⟩,⟨true,566421066910⟩⟩,
        ⟨⟨false,62064405769⟩,⟨false,62235225070⟩⟩, ⟨⟨true,6833743484⟩,⟨true,6809649512⟩⟩,
        ⟨⟨false,748133681⟩,⟨false,751376838⟩⟩, ⟨⟨true,82723003⟩,⟨true,82299731⟩⟩,
        ⟨⟨false,9065121⟩,⟨false,9119195⟩⟩, ⟨⟨true,1006577⟩,⟨true,999745⟩⟩,
        ⟨⟨false,110379⟩,⟨false,111260⟩⟩, ⟨⟨true,12332⟩,⟨true,12183⟩⟩,
        ⟨⟨false,1325⟩,⟨false,1389⟩⟩, ⟨⟨true,178⟩,⟨true,123⟩⟩], [
        ⟨⟨false,5207489311161⟩,⟨false,5213760920357⟩⟩,
        ⟨⟨true,570963197825⟩,⟨true,569841164673⟩⟩,
        ⟨⟨false,62440153479⟩,⟨false,62611508869⟩⟩, ⟨⟨true,6875170852⟩,⟨true,6850984611⟩⟩,
        ⟨⟨false,752686686⟩,⟨false,755943727⟩⟩, ⟨⟨true,83227091⟩,⟨true,82801872⟩⟩,
        ⟨⟨false,9120569⟩,⟨false,9174908⟩⟩, ⟨⟨true,1012740⟩,⟨true,1005875⟩⟩,
        ⟨⟨false,111057⟩,⟨false,111942⟩⟩, ⟨⟨true,12406⟩,⟨true,12258⟩⟩,
        ⟨⟨false,1332⟩,⟨false,1399⟩⟩, ⟨⟨true,178⟩,⟨true,125⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8509550135042⟩,⟨false,8519307880278⟩⟩, [
        ⟨⟨false,8463351008388⟩,⟨false,8473119604533⟩⟩,
        ⟨⟨true,881562876151⟩,⟨true,879849034584⟩⟩,
        ⟨⟨false,92004289146⟩,⟨false,92257188437⟩⟩, ⟨⟨true,9709108568⟩,⟨true,9674695121⟩⟩,
        ⟨⟨false,1022778232⟩,⟨false,1027250810⟩⟩, ⟨⟨true,109237300⟩,⟨true,108672506⟩⟩,
        ⟨⟨false,11601827⟩,⟨false,11671836⟩⟩, ⟨⟨true,1252755⟩,⟨true,1244130⟩⟩,
        ⟨⟨false,133946⟩,⟨false,135053⟩⟩, ⟨⟨true,14656⟩,⟨true,14439⟩⟩,
        ⟨⟨false,1520⟩,⟨false,1637⟩⟩, ⟨⟨true,224⟩,⟨true,118⟩⟩], [
        ⟨⟨false,8509550135042⟩,⟨false,8519307880278⟩⟩,
        ⟨⟨true,886423871951⟩,⟨true,884707218120⟩⟩,
        ⟨⟨false,92517893448⟩,⟨false,92771511508⟩⟩, ⟨⟨true,9763803012⟩,⟨true,9729268028⟩⟩,
        ⟨⟨false,1028604555⟩,⟨false,1033094976⟩⟩, ⟨⟨true,109864563⟩,⟨true,109297328⟩⟩,
        ⟨⟨false,11669112⟩,⟨false,11739448⟩⟩, ⟨⟨true,1260070⟩,⟨true,1251407⟩⟩,
        ⟨⟨false,134736⟩,⟨false,135848⟩⟩, ⟨⟨true,14742⟩,⟨true,14523⟩⟩,
        ⟨⟨false,1530⟩,⟨false,1649⟩⟩, ⟨⟨true,225⟩,⟨true,120⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10585638514910⟩,⟨false,10597279721891⟩⟩, [
        ⟨⟨false,10532577579001⟩,⟨false,10544234438918⟩⟩,
        ⟨⟨true,1049889530510⟩,⟨true,1047866653023⟩⟩,
        ⟨⟨false,105681170709⟩,⟨false,105972154197⟩⟩,
        ⟨⟨true,10829352566⟩,⟨true,10790755487⟩⟩, ⟨⟨false,1114071056⟩,⟨false,1118975621⟩⟩,
        ⟨⟨true,116765580⟩,⟨true,116157832⟩⟩, ⟨⟨false,12216970⟩,⟨false,12291168⟩⟩,
        ⟨⟨true,1303835⟩,⟨true,1294781⟩⟩, ⟨⟨false,138105⟩,⟨false,139296⟩⟩,
        ⟨⟨true,15032⟩,⟨true,14759⟩⟩, ⟨⟨false,1524⟩,⟨false,1690⟩⟩, ⟨⟨true,256⟩,⟨true,102⟩⟩], [
        ⟨⟨false,10585638514910⟩,⟨false,10597279721891⟩⟩,
        ⟨⟨true,1055310614730⟩,⟨true,1053284777471⟩⟩,
        ⟨⟨false,106240578051⟩,⟨false,106532337329⟩⟩,
        ⟨⟨true,10887810984⟩,⟨true,10849083931⟩⟩, ⟨⟨false,1120206023⟩,⟨false,1125129431⟩⟩,
        ⟨⟨true,117418375⟩,⟨true,116808079⟩⟩, ⟨⟨false,12286355⟩,⟨false,12360889⟩⟩,
        ⟨⟨true,1311324⟩,⟨true,1302231⟩⟩, ⟨⟨false,138910⟩,⟨false,140103⟩⟩,
        ⟨⟨true,15118⟩,⟨true,14844⟩⟩, ⟨⟨false,1534⟩,⟨false,1702⟩⟩, ⟨⟨true,257⟩,⟨true,104⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11879866221830⟩,⟨false,11892489433337⟩⟩, [
        ⟨⟨false,11823890344326⟩,⟨false,11836532308837⟩⟩,
        ⟨⟨true,1136516350156⟩,⟨true,1134335283415⟩⟩,
        ⟨⟨false,111492809337⟩,⟨false,111800775974⟩⟩,
        ⟨⟨true,11222964976⟩,⟨true,11182783431⟩⟩, ⟨⟨false,1140609376⟩,⟨false,1145651647⟩⟩,
        ⟨⟨true,118579763⟩,⟨true,117960516⟩⟩, ⟨⟨false,12339816⟩,⟨false,12414975⟩⟩,
        ⟨⟨true,1312330⟩,⟨true,1303163⟩⟩, ⟨⟨false,138658⟩,⟨false,139902⟩⟩,
        ⟨⟨true,15096⟩,⟨true,14773⟩⟩, ⟨⟨false,1508⟩,⟨false,1722⟩⟩, ⟨⟨true,288⟩,⟨true,86⟩⟩], [
        ⟨⟨false,11879866221830⟩,⟨false,11892489433337⟩⟩,
        ⟨⟨true,1142134075977⟩,⟨true,1139950038247⟩⟩,
        ⟨⟨false,112065527649⟩,⟨false,112374286092⟩⟩,
        ⟨⟨true,11282329734⟩,⟨true,11242016072⟩⟩, ⟨⟨false,1146805967⟩,⟨false,1151867304⟩⟩,
        ⟨⟨true,119236791⟩,⟨true,118614974⟩⟩, ⟨⟨false,12409487⟩,⟨false,12484988⟩⟩,
        ⟨⟨true,1319839⟩,⟨true,1310629⟩⟩, ⟨⟨false,139464⟩,⟨false,140710⟩⟩,
        ⟨⟨true,15183⟩,⟨true,14858⟩⟩, ⟨⟨false,1518⟩,⟨false,1734⟩⟩, ⟨⟨true,289⟩,⟨true,88⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12679847150646⟩,⟨false,12692958644340⟩⟩, [
        ⟨⟨false,12622754110142⟩,⟨false,12635886077855⟩⟩,
        ⟨⟨true,1178651386802⟩,⟨true,1176390537683⟩⟩,
        ⟨⟨false,113720233630⟩,⟨false,114035374451⟩⟩,
        ⟨⟨true,11342178342⟩,⟨true,11301452665⟩⟩, ⟨⟨false,1146967491⟩,⟨false,1152047881⟩⟩,
        ⟨⟨true,118924833⟩,⟨true,118303008⟩⟩, ⟨⟨false,12358348⟩,⟨false,12433703⟩⟩,
        ⟨⟨true,1313374⟩,⟨true,1304149⟩⟩, ⟨⟨false,138688⟩,⟨false,139981⟩⟩,
        ⟨⟨true,15128⟩,⟨true,14757⟩⟩, ⟨⟨false,1492⟩,⟨false,1754⟩⟩, ⟨⟨true,320⟩,⟨true,70⟩⟩], [
        ⟨⟨false,12679847150646⟩,⟨false,12692958644340⟩⟩,
        ⟨⟨true,1184328621095⟩,⟨true,1182064811087⟩⟩,
        ⟨⟨false,114296140873⟩,⟨false,114612077448⟩⟩,
        ⟨⟨true,11401715348⟩,⟨true,11360857087⟩⟩, ⟨⟨false,1153173383⟩,⟨false,1158272878⟩⟩,
        ⟨⟨true,119582371⟩,⟨true,118957974⟩⟩, ⟨⟨false,12428043⟩,⟨false,12503742⟩⟩,
        ⟨⟨true,1320883⟩,⟨true,1311616⟩⟩, ⟨⟨false,139494⟩,⟨false,140789⟩⟩,
        ⟨⟨true,15215⟩,⟨true,14842⟩⟩, ⟨⟨false,1502⟩,⟨false,1766⟩⟩, ⟨⟨true,321⟩,⟨true,72⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13170136725467⟩,⟨false,13183474755918⟩⟩, [
        ⟨⟨false,13112679962643⟩,⟨false,13126039285016⟩⟩,
        ⟨⟨true,1197428342317⟩,⟨true,1195127588829⟩⟩,
        ⟨⟨false,114445179419⟩,⟨false,114763120374⟩⟩,
        ⟨⟨true,11370697127⟩,⟨true,11329810831⟩⟩, ⟨⟨false,1148088242⟩,⟨false,1153177106⟩⟩,
        ⟨⟨true,118969991⟩,⟨true,118347711⟩⟩, ⟨⟨false,12360126⟩,⟨false,12435547⟩⟩,
        ⟨⟨true,1313472⟩,⟨true,1304198⟩⟩, ⟨⟨false,138672⟩,⟨false,140013⟩⟩,
        ⟨⟨true,15160⟩,⟨true,14741⟩⟩, ⟨⟨false,1476⟩,⟨false,1786⟩⟩, ⟨⟨true,352⟩,⟨true,54⟩⟩], [
        ⟨⟨false,13170136725467⟩,⟨false,13183474755918⟩⟩,
        ⟨⟨true,1203119798425⟩,⟨true,1200816090047⟩⟩,
        ⟨⟨false,115021648966⟩,⟨false,115340386502⟩⟩,
        ⟨⟨true,11430256649⟩,⟨true,11389237690⟩⟩, ⟨⟨false,1154295035⟩,⟨false,1159403010⟩⟩,
        ⟨⟨true,119627567⟩,⟨true,119002714⟩⟩, ⟨⟨false,12429822⟩,⟨false,12505587⟩⟩,
        ⟨⟨true,1320981⟩,⟨true,1311665⟩⟩, ⟨⟨false,139478⟩,⟨false,140821⟩⟩,
        ⟨⟨true,15247⟩,⟨true,14826⟩⟩, ⟨⟨false,1486⟩,⟨false,1798⟩⟩, ⟨⟨true,353⟩,⟨true,56⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13468077379740⟩,⟨false,13481508902752⟩⟩, [
        ⟨⟨false,13410533537169⟩,⟨false,13423986661329⟩⟩,
        ⟨⟨true,1204526756557⟩,⟨true,1202205965901⟩⟩,
        ⟨⟨false,114618527625⟩,⟨false,114937416486⟩⟩,
        ⟨⟨true,11375092729⟩,⟨true,11334170529⟩⟩, ⟨⟨false,1148200418⟩,⟨false,1153290563⟩⟩,
        ⟨⟨true,118972996⟩,⟨true,118350633⟩⟩, ⟨⟨false,12360180⟩,⟨false,12435651⟩⟩,
        ⟨⟨true,1313504⟩,⟨true,1304182⟩⟩, ⟨⟨false,138656⟩,⟨false,140045⟩⟩,
        ⟨⟨true,15192⟩,⟨true,14725⟩⟩, ⟨⟨false,1460⟩,⟨false,1818⟩⟩, ⟨⟨true,384⟩,⟨true,38⟩⟩], [
        ⟨⟨false,13468077379740⟩,⟨false,13481508902752⟩⟩,
        ⟨⟨true,1210220401130⟩,⟨true,1207896657021⟩⟩,
        ⟨⟨false,115195053520⟩,⟨false,115514739103⟩⟩,
        ⟨⟨true,11434653741⟩,⟨true,11393598862⟩⟩, ⟨⟨false,1154407249⟩,⟨false,1159516509⟩⟩,
        ⟨⟨true,119630573⟩,⟨true,119005638⟩⟩, ⟨⟨false,12429876⟩,⟨false,12505691⟩⟩,
        ⟨⟨true,1321013⟩,⟨true,1311649⟩⟩, ⟨⟨false,139462⟩,⟨false,140853⟩⟩,
        ⟨⟨true,15279⟩,⟨true,14810⟩⟩, ⟨⟨false,1470⟩,⟨false,1830⟩⟩, ⟨⟨true,385⟩,⟨true,40⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13647596601821⟩,⟨false,13661057855799⟩⟩, [
        ⟨⟨false,13590043506160⟩,⟨false,13603526424911⟩⟩,
        ⟨⟨true,1206189277681⟩,⟨true,1203858189575⟩⟩,
        ⟨⟨false,114636861450⟩,⟨false,114955966380⟩⟩,
        ⟨⟨true,11375320602⟩,⟨true,11334394433⟩⟩, ⟨⟨false,1148203288⟩,⟨false,1153293541⟩⟩,
        ⟨⟨true,118973062⟩,⟨true,118350651⟩⟩, ⟨⟨false,12360164⟩,⟨false,12435683⟩⟩,
        ⟨⟨true,1313536⟩,⟨true,1304166⟩⟩, ⟨⟨false,138640⟩,⟨false,140077⟩⟩,
        ⟨⟨true,15224⟩,⟨true,14709⟩⟩, ⟨⟨false,1444⟩,⟨false,1850⟩⟩, ⟨⟨true,416⟩,⟨true,22⟩⟩], [
        ⟨⟨false,13647596601821⟩,⟨false,13661057855799⟩⟩,
        ⟨⟨true,1211883035206⟩,⟨true,1209548993640⟩⟩,
        ⟨⟨false,115213388802⟩,⟨false,115533290464⟩⟩,
        ⟨⟨true,11434881633⟩,⟨true,11393822786⟩⟩, ⟨⟨false,1154410120⟩,⟨false,1159519488⟩⟩,
        ⟨⟨true,119630639⟩,⟨true,119005656⟩⟩, ⟨⟨false,12429860⟩,⟨false,12505723⟩⟩,
        ⟨⟨true,1321045⟩,⟨true,1311633⟩⟩, ⟨⟨false,139446⟩,⟨false,140885⟩⟩,
        ⟨⟨true,15311⟩,⟨true,14794⟩⟩, ⟨⟨false,1454⟩,⟨false,1862⟩⟩, ⟨⟨true,417⟩,⟨true,24⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13754838895063⟩,⟨false,13768316910371⟩⟩, [
        ⟨⟨false,13697283268515⟩,⟨false,13710782974442⟩⟩,
        ⟨⟨true,1205611977757⟩,⟨true,1203274934835⟩⟩,
        ⟨⟨false,114641861196⟩,⟨false,114961038273⟩⟩,
        ⟨⟨true,11375271895⟩,⟨true,11334344692⟩⟩, ⟨⟨false,1148203779⟩,⟨false,1153294089⟩⟩,
        ⟨⟨true,118973077⟩,⟨true,118350618⟩⟩, ⟨⟨false,12360148⟩,⟨false,12435715⟩⟩,
        ⟨⟨true,1313553⟩,⟨true,1304135⟩⟩, ⟨⟨false,138624⟩,⟨false,140109⟩⟩,
        ⟨⟨true,15241⟩,⟨true,14678⟩⟩, ⟨⟨false,1428⟩,⟨false,1882⟩⟩, ⟨⟨true,433⟩,⟨false,9⟩⟩], [
        ⟨⟨false,13754838895063⟩,⟨false,13768316910371⟩⟩,
        ⟨⟨true,1211305710560⟩,⟨true,1208965714399⟩⟩,
        ⟨⟨false,115218388805⟩,⟨false,115538362616⟩⟩,
        ⟨⟨true,11434832923⟩,⟨true,11393773044⟩⟩, ⟨⟨false,1154410611⟩,⟨false,1159520036⟩⟩,
        ⟨⟨true,119630654⟩,⟨true,119005623⟩⟩, ⟨⟨false,12429844⟩,⟨false,12505755⟩⟩,
        ⟨⟨true,1321062⟩,⟨true,1311602⟩⟩, ⟨⟨false,139430⟩,⟨false,140917⟩⟩,
        ⟨⟨true,15328⟩,⟨true,14763⟩⟩, ⟨⟨false,1438⟩,⟨false,1894⟩⟩, ⟨⟨true,434⟩,⟨false,7⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13818355743407⟩,⟨false,13831853736281⟩⟩, [
        ⟨⟨false,13760786642066⟩,⟨false,13774306393389⟩⟩,
        ⟨⟨true,1204335262800⟩,⟨true,1201994244778⟩⟩,
        ⟨⟨false,114668665089⟩,⟨false,114987991282⟩⟩,
        ⟨⟨true,11374686604⟩,⟨true,11333754555⟩⟩, ⟨⟨false,1148216992⟩,⟨false,1153307484⟩⟩,
        ⟨⟨true,118972793⟩,⟨true,118350282⟩⟩, ⟨⟨false,12360134⟩,⟨false,12435749⟩⟩,
        ⟨⟨true,1313569⟩,⟨true,1304103⟩⟩, ⟨⟨false,138608⟩,⟨false,140141⟩⟩,
        ⟨⟨true,15257⟩,⟨true,14646⟩⟩, ⟨⟨false,1412⟩,⟨false,1914⟩⟩, ⟨⟨true,449⟩,⟨false,41⟩⟩], [
        ⟨⟨false,13818355743407⟩,⟨false,13831853736281⟩⟩,
        ⟨⟨true,1210028701322⟩,⟨true,1207684730838⟩⟩,
        ⟨⟨false,115245199346⟩,⟨false,115565322277⟩⟩,
        ⟨⟨true,11434247478⟩,⟨true,11393182752⟩⟩, ⟨⟨false,1154423826⟩,⟨false,1159533432⟩⟩,
        ⟨⟨true,119630370⟩,⟨true,119005287⟩⟩, ⟨⟨false,12429830⟩,⟨false,12505789⟩⟩,
        ⟨⟨true,1321078⟩,⟨true,1311570⟩⟩, ⟨⟨false,139414⟩,⟨false,140949⟩⟩,
        ⟨⟨true,15344⟩,⟨true,14731⟩⟩, ⟨⟨false,1422⟩,⟨false,1926⟩⟩, ⟨⟨true,450⟩,⟨false,39⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13855656265501⟩,⟨false,13869172059467⟩⟩, [
        ⟨⟨false,13798064033554⟩,⟨false,13811601655380⟩⟩,
        ⟨⟨true,1203034085324⟩,⟨true,1200690296867⟩⟩,
        ⟨⟨false,114714753990⟩,⟨false,115034255770⟩⟩,
        ⟨⟨true,11373030379⟩,⟨true,11332089393⟩⟩, ⟨⟨false,1148277318⟩,⟨false,1153368272⟩⟩,
        ⟨⟨true,118970590⟩,⟨true,118348012⟩⟩, ⟨⟨false,12360191⟩,⟨false,12435856⟩⟩,
        ⟨⟨true,1313585⟩,⟨true,1304071⟩⟩, ⟨⟨false,138592⟩,⟨false,140173⟩⟩,
        ⟨⟨true,15273⟩,⟨true,14614⟩⟩, ⟨⟨false,1396⟩,⟨false,1946⟩⟩, ⟨⟨true,465⟩,⟨false,73⟩⟩], [
        ⟨⟨false,13855656265501⟩,⟨false,13869172059467⟩⟩,
        ⟨⟨true,1208726692703⟩,⟨true,1206379952822⟩⟩,
        ⟨⟨false,115291318533⟩,⟨false,115611617055⟩⟩,
        ⟨⟨true,11432590134⟩,⟨true,11391516470⟩⟩, ⟨⟨false,1154484194⟩,⟨false,1159594263⟩⟩,
        ⟨⟨true,119628164⟩,⟨true,119003016⟩⟩, ⟨⟨false,12429888⟩,⟨false,12505896⟩⟩,
        ⟨⟨true,1321094⟩,⟨true,1311538⟩⟩, ⟨⟨false,139398⟩,⟨false,140981⟩⟩,
        ⟨⟨true,15360⟩,⟨true,14699⟩⟩, ⟨⟨false,1406⟩,⟨false,1958⟩⟩, ⟨⟨true,466⟩,⟨false,71⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13877375474340⟩,⟨false,13890905264762⟩⟩, [
        ⟨⟨false,13819756077873⟩,⟨false,13833307750404⟩⟩,
        ⟨⟨true,1201954158922⟩,⟨true,1199608397454⟩⟩,
        ⟨⟨false,114768909288⟩,⟨false,115088580305⟩⟩,
        ⟨⟨true,11370294728⟩,⟨true,11329341790⟩⟩, ⟨⟨false,1148416489⟩,⟨false,1153508257⟩⟩,
        ⟨⟨true,118963480⟩,⟨true,118340806⟩⟩, ⟨⟨false,12360534⟩,⟨false,12436249⟩⟩,
        ⟨⟨true,1313591⟩,⟨true,1304029⟩⟩, ⟨⟨false,138576⟩,⟨false,140205⟩⟩,
        ⟨⟨true,15289⟩,⟨true,14582⟩⟩, ⟨⟨false,1380⟩,⟨false,1978⟩⟩, ⟨⟨true,481⟩,⟨false,105⟩⟩], [
        ⟨⟨false,13877375474340⟩,⟨false,13890905264762⟩⟩,
        ⟨⟨true,1207645394149⟩,⟨true,1205296682151⟩⟩,
        ⟨⟨false,115345543647⟩,⟨false,115666011444⟩⟩,
        ⟨⟨true,11429850906⟩,⟨true,11388765284⟩⟩, ⟨⟨false,1154623547⟩,⟨false,1159734432⟩⟩,
        ⟨⟨true,119621047⟩,⟨true,118995802⟩⟩, ⟨⟨false,12430232⟩,⟨false,12506290⟩⟩,
        ⟨⟨true,1321100⟩,⟨true,1311496⟩⟩, ⟨⟨false,139382⟩,⟨false,141013⟩⟩,
        ⟨⟨true,15376⟩,⟨true,14667⟩⟩, ⟨⟨false,1390⟩,⟨false,1990⟩⟩, ⟨⟨true,482⟩,⟨false,103⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13889914858592⟩,⟨false,13903454882488⟩⟩, [
        ⟨⟨false,13832269041961⟩,⟨false,13845830983743⟩⟩,
        ⟨⟨true,1201144060993⟩,⟨true,1198796866832⟩⟩,
        ⟨⟨false,114821583119⟩,⟨false,115141402476⟩⟩,
        ⟨⟨true,11366854762⟩,⟨true,11325888543⟩⟩, ⟨⟨false,1148642109⟩,⟨false,1153735011⟩⟩,
        ⟨⟨true,118948640⟩,⟨true,118325831⟩⟩, ⟨⟨false,12361494⟩,⟨false,12437263⟩⟩,
        ⟨⟨true,1313550⟩,⟨true,1303940⟩⟩, ⟨⟨false,138560⟩,⟨false,140237⟩⟩,
        ⟨⟨true,15305⟩,⟨true,14550⟩⟩, ⟨⟨false,1364⟩,⟨false,2010⟩⟩, ⟨⟨true,497⟩,⟨false,137⟩⟩], [
        ⟨⟨false,13889914858592⟩,⟨false,13903454882488⟩⟩,
        ⟨⟨true,1206833570762⟩,⟨true,1204483426657⟩⟩,
        ⟨⟨false,115398330651⟩,⟨false,115718946876⟩⟩,
        ⟨⟨true,11426403485⟩,⟨true,11385304568⟩⟩, ⟨⟨false,1154849663⟩,⟨false,1159961681⟩⟩,
        ⟨⟨true,119606174⟩,⟨true,118980796⟩⟩, ⟨⟨false,12431195⟩,⟨false,12507306⟩⟩,
        ⟨⟨true,1321059⟩,⟨true,1311407⟩⟩, ⟨⟨false,139366⟩,⟨false,141045⟩⟩,
        ⟨⟨true,15392⟩,⟨true,14635⟩⟩, ⟨⟨false,1374⟩,⟨false,2022⟩⟩, ⟨⟨true,498⟩,⟨false,135⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13897092992213⟩,⟨false,13910640138783⟩⟩, [
        ⟨⟨false,13839424264828⟩,⟨false,13852993349355⟩⟩,
        ⟨⟨true,1200573263866⟩,⟨true,1198225033377⟩⟩,
        ⟨⟨false,114867249363⟩,⟨false,115187191262⟩⟩,
        ⟨⟨true,11363190664⟩,⟨true,11322211264⟩⟩, ⟨⟨false,1148936952⟩,⟨false,1154031203⟩⟩,
        ⟨⟨true,118924867⟩,⟨true,118301882⟩⟩, ⟨⟨false,12363395⟩,⟨false,12439227⟩⟩,
        ⟨⟨true,1313419⟩,⟨true,1303759⟩⟩, ⟨⟨false,138547⟩,⟨false,140273⟩⟩,
        ⟨⟨true,15321⟩,⟨true,14518⟩⟩, ⟨⟨false,1348⟩,⟨false,2042⟩⟩, ⟨⟨true,513⟩,⟨false,169⟩⟩], [
        ⟨⟨false,13897092992213⟩,⟨false,13910640138783⟩⟩,
        ⟨⟨true,1206260935290⟩,⟨true,1203909754888⟩⟩,
        ⟨⟨false,115444144828⟩,⟨false,115764883728⟩⟩,
        ⟨⟨true,11422727447⟩,⟨true,11381615326⟩⟩, ⟨⟨false,1155145471⟩,⟨false,1160258842⟩⟩,
        ⟨⟨true,119582323⟩,⟨true,118956769⟩⟩, ⟨⟨false,12433102⟩,⟨false,12509275⟩⟩,
        ⟨⟨true,1320927⟩,⟨true,1311226⟩⟩, ⟨⟨false,139354⟩,⟨false,141081⟩⟩,
        ⟨⟨true,15408⟩,⟨true,14603⟩⟩, ⟨⟨false,1358⟩,⟨false,2054⟩⟩, ⟨⟨true,514⟩,⟨false,167⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13901167263867⟩,⟨false,13914719189284⟩⟩, [
        ⟨⟨false,13843480170966⟩,⟨false,13857054043375⟩⟩,
        ⟨⟨true,1200188429090⟩,⟨true,1197839463128⟩⟩,
        ⟨⟨false,114903839204⟩,⟨false,115223878452⟩⟩,
        ⟨⟨true,11359704575⟩,⟨true,11318713050⟩⟩, ⟨⟨false,1149269769⟩,⟨false,1154365475⟩⟩,
        ⟨⟨true,118893046⟩,⟨true,118269855⟩⟩, ⟨⟨false,12366424⟩,⟨false,12442321⟩⟩,
        ⟨⟨true,1313149⟩,⟨true,1303440⟩⟩, ⟨⟨false,138552⟩,⟨false,140326⟩⟩,
        ⟨⟨true,15337⟩,⟨true,14486⟩⟩, ⟨⟨false,1332⟩,⟨false,2074⟩⟩, ⟨⟨true,529⟩,⟨false,201⟩⟩], [
        ⟨⟨false,13901167263867⟩,⟨false,13914719189284⟩⟩,
        ⟨⟨true,1205874350675⟩,⟨true,1203522434336⟩⟩,
        ⟨⟨false,115480901738⟩,⟨false,115801738165⟩⟩,
        ⟨⟨true,11419225373⟩,⟨true,11378101098⟩⟩, ⟨⟨false,1155479823⟩,⟨false,1160594647⟩⟩,
        ⟨⟨true,119550356⟩,⟨true,118924592⟩⟩, ⟨⟨false,12436146⟩,⟨false,12512384⟩⟩,
        ⟨⟨true,1320656⟩,⟨true,1310905⟩⟩, ⟨⟨false,139359⟩,⟨false,141134⟩⟩,
        ⟨⟨true,15424⟩,⟨true,14571⟩⟩, ⟨⟨false,1342⟩,⟨false,2086⟩⟩, ⟨⟨true,530⟩,⟨false,199⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13903460197801⟩,⟨false,13917015237220⟩⟩, [
        ⟨⟨false,13845759216079⟩,⟨false,13859336204707⟩⟩,
        ⟨⟨true,1199937581004⟩,⟨true,1197588104302⟩⟩,
        ⟨⟨false,114931492318⟩,⟨false,115251606729⟩⟩,
        ⟨⟨true,11356651427⟩,⟨true,11315649383⟩⟩, ⟨⟨false,1149607377⟩,⟨false,1154704526⟩⟩,
        ⟨⟨true,118855675⟩,⟨true,118232256⟩⟩, ⟨⟨false,12370547⟩,⟨false,12446517⟩⟩,
        ⟨⟨true,1312712⟩,⟨true,1302952⟩⟩, ⟨⟨false,138579⟩,⟨false,140401⟩⟩,
        ⟨⟨true,15353⟩,⟨true,14454⟩⟩, ⟨⟨false,1316⟩,⟨false,2106⟩⟩, ⟨⟨true,545⟩,⟨false,233⟩⟩], [
        ⟨⟨false,13903460197801⟩,⟨false,13917015237220⟩⟩,
        ⟨⟨true,1205621969099⟩,⟨true,1203269541204⟩⟩,
        ⟨⟨false,115508724430⟩,⟨false,115829636234⟩⟩,
        ⟨⟨true,11416153442⟩,⟨true,11375018612⟩⟩, ⟨⟨false,1155819515⟩,⟨false,1160935784⟩⟩,
        ⟨⟨true,119512753⟩,⟨true,118886759⟩⟩, ⟨⟨false,12440296⟩,⟨false,12516603⟩⟩,
        ⟨⟨true,1320216⟩,⟨true,1310415⟩⟩, ⟨⟨false,139386⟩,⟨false,141209⟩⟩,
        ⟨⟨true,15440⟩,⟨true,14539⟩⟩, ⟨⟨false,1326⟩,⟨false,2118⟩⟩, ⟨⟨true,546⟩,⟨false,231⟩⟩,
        ⟨⟨true,250⟩,⟨false,524⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨false,373048587995⟩,⟨false,382865656100⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,373048587995⟩,⟨false,382865656100⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z75B0
