import Discharge.CalEarly.P3Z88D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z88B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z88D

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

private def midA : Iv := ⟨⟨false,22693037508213⟩,⟨false,22695076446064⟩⟩
private def halfA : Iv := ⟨⟨false,4015346722782⟩,⟨false,4015410045286⟩⟩
private def midB : Iv := ⟨⟨false,30740219729706⟩,⟨false,30741270859883⟩⟩
private def halfB : Iv := ⟨⟨false,4030784368533⟩,⟨false,4031835498710⟩⟩
private def midDiff : Iv := ⟨⟨true,8047182221496⟩,⟨true,8046194413817⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4140915480391⟩,⟨true,4140858541865⟩⟩,
    ⟨⟨false,132051675135⟩,⟨false,132052602162⟩⟩, ⟨⟨false,1180110516⟩,⟨false,1180201408⟩⟩,
    ⟨⟨true,13613109⟩,⟨true,13612977⟩⟩, ⟨⟨true,1048174⟩,⟨true,1048082⟩⟩,
    ⟨⟨false,10891⟩,⟨false,10895⟩⟩, ⟨⟨false,1363⟩,⟨false,1367⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4140860667715⟩,⟨false,4140913390392⟩⟩,
    ⟨⟨false,127933209512⟩,⟨false,127969229075⟩⟩, ⟨⟨false,1384088404⟩,⟨false,1384760101⟩⟩,
    ⟨⟨true,11123211⟩,⟨true,11110453⟩⟩, ⟨⟨true,1176160⟩,⟨true,1174880⟩⟩,
    ⟨⟨false,4021⟩,⟨false,4044⟩⟩, ⟨⟨false,1700⟩,⟨false,1709⟩⟩, ⟨⟨false,18⟩,⟨false,22⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1842664463363⟩,⟨false,1843271533225⟩⟩, [
        ⟨⟨false,1831096867588⟩,⟨false,1831710218441⟩⟩,
        ⟨⟨true,205429576583⟩,⟨true,205258850448⟩⟩,
        ⟨⟨false,23040375491⟩,⟨false,23071219526⟩⟩, ⟨⟨true,2594625012⟩,⟨true,2589818625⟩⟩,
        ⟨⟨false,291497880⟩,⟨false,292192662⟩⟩, ⟨⟨true,32949446⟩,⟨true,32853440⟩⟩,
        ⟨⟨false,3707631⟩,⟨false,3720531⟩⟩, ⟨⟨true,420673⟩,⟨true,418947⟩⟩,
        ⟨⟨false,47387⟩,⟨false,47640⟩⟩, ⟨⟨true,5420⟩,⟨true,5345⟩⟩,
        ⟨⟨false,583⟩,⟨false,636⟩⟩, ⟨⟨true,94⟩,⟨true,44⟩⟩], [
        ⟨⟨false,1842664463363⟩,⟨false,1843271533225⟩⟩,
        ⟨⟨true,206729791929⟩,⟨true,206559098861⟩⟩,
        ⟨⟨false,23186726541⟩,⟨false,23217644085⟩⟩, ⟨⟨true,2611136890⟩,⟨true,2606313341⟩⟩,
        ⟨⟨false,293359395⟩,⟨false,294057131⟩⟩, ⟨⟨true,33160252⟩,⟨true,33063793⟩⟩,
        ⟨⟨false,3731434⟩,⟨false,3744394⟩⟩, ⟨⟨true,423379⟩,⟨true,421647⟩⟩,
        ⟨⟨false,47693⟩,⟨false,47947⟩⟩, ⟨⟨true,5456⟩,⟨true,5382⟩⟩,
        ⟨⟨false,586⟩,⟨false,641⟩⟩, ⟨⟨true,94⟩,⟨true,45⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3182993597066⟩,⟨false,3183991253636⟩⟩, [
        ⟨⟨false,3165042149413⟩,⟨false,3166050583609⟩⟩,
        ⟨⟨true,335700641770⟩,⟨true,335417141704⟩⟩,
        ⟨⟨false,35763710551⟩,⟨false,35813002599⟩⟩, ⟨⟨true,3843172668⟩,⟨true,3835815942⟩⟩,
        ⟨⟨false,413737040⟩,⟨false,414756663⟩⟩, ⟨⟨true,45002380⟩,⟨true,44866921⟩⟩,
        ⟨⟨false,4890334⟩,⟨false,4907900⟩⟩, ⟨⟨true,537857⟩,⟨true,535564⟩⟩,
        ⟨⟨false,58887⟩,⟨false,59243⟩⟩, ⟨⟨true,6592⟩,⟨true,6460⟩⟩,
        ⟨⟨false,672⟩,⟨false,773⟩⟩, ⟨⟨true,130⟩,⟨true,31⟩⟩], [
        ⟨⟨false,3182993597066⟩,⟨false,3183991253636⟩⟩,
        ⟨⟨true,337625966368⟩,⟨true,337342565993⟩⟩,
        ⟨⟨false,35971395252⟩,⟨false,36020791740⟩⟩, ⟨⟨true,3865719181⟩,⟨true,3858338489⟩⟩,
        ⟨⟨false,416191994⟩,⟨false,417215620⟩⟩, ⟨⟨true,45271852⟩,⟨true,45135796⟩⟩,
        ⟨⟨false,4919917⟩,⟨false,4937563⟩⟩, ⟨⟨true,541141⟩,⟨true,538835⟩⟩,
        ⟨⟨false,59250⟩,⟨false,59606⟩⟩, ⟨⟨true,6632⟩,⟨true,6504⟩⟩,
        ⟨⟨false,675⟩,⟨false,780⟩⟩, ⟨⟨true,130⟩,⟨true,32⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4149843505726⟩,⟨false,4151086178543⟩⟩, [
        ⟨⟨false,4128556195189⟩,⟨false,4129812677695⟩⟩,
        ⟨⟨true,415728845091⟩,⟨true,415371177523⟩⟩,
        ⟨⟨false,42415403754⟩,⟨false,42475443331⟩⟩, ⟨⟨true,4399237848⟩,⟨true,4390592896⟩⟩,
        ⟨⟨false,460122386⟩,⟨false,461283355⟩⟩, ⟨⟨true,48904883⟩,⟨true,48754660⟩⟩,
        ⟨⟨false,5216940⟩,⟨false,5236031⟩⟩, ⟨⟨true,565526⟩,⟨true,563052⟩⟩,
        ⟨⟨false,61183⟩,⟨false,61601⟩⟩, ⟨⟨true,6815⟩,⟨true,6632⟩⟩,
        ⟨⟨false,664⟩,⟨false,814⟩⟩, ⟨⟨true,162⟩,⟨true,15⟩⟩], [
        ⟨⟨false,4149843505726⟩,⟨false,4151086178543⟩⟩,
        ⟨⟨true,417932339644⟩,⟨true,417574827555⟩⟩,
        ⟨⟨false,42646351299⟩,⟨false,42706507541⟩⟩, ⟨⟨true,4423736609⟩,⟨true,4415065210⟩⟩,
        ⟨⟨false,462741149⟩,⟨false,463906451⟩⟩, ⟨⟨true,49188188⟩,⟨true,49037330⟩⟩,
        ⟨⟨false,5247688⟩,⟨false,5266861⟩⟩, ⟨⟨true,568906⟩,⟨true,566422⟩⟩,
        ⟨⟨false,61556⟩,⟨false,61973⟩⟩, ⟨⟨true,6856⟩,⟨true,6676⟩⟩,
        ⟨⟨false,668⟩,⟨false,821⟩⟩, ⟨⟨true,162⟩,⟨true,16⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4841497785309⟩,⟨false,4842889488928⟩⟩, [
        ⟨⟨false,4818589547089⟩,⟨false,4819996980599⟩⟩,
        ⟨⟨true,462920419995⟩,⟨true,462514055295⟩⟩,
        ⟨⟨false,45648457979⟩,⟨false,45714552375⟩⟩, ⟨⟨true,4622398427⟩,⟨true,4613144007⟩⟩,
        ⟨⟨false,475497866⟩,⟨false,476714685⟩⟩, ⟨⟨true,49975774⟩,⟨true,49820672⟩⟩,
        ⟨⟨false,5291089⟩,⟨false,5310622⟩⟩, ⟨⟨true,570757⟩,⟨true,568208⟩⟩,
        ⟨⟨false,61522⟩,⟨false,61990⟩⟩, ⟨⟨true,6864⟩,⟨true,6633⟩⟩,
        ⟨⟨false,648⟩,⟨false,846⟩⟩, ⟨⟨true,194⟩,⟨false,1⟩⟩], [
        ⟨⟨false,4841497785309⟩,⟨false,4842889488928⟩⟩,
        ⟨⟨true,465235458536⟩,⟨true,464829284355⟩⟩,
        ⟨⟨false,45887114282⟩,⟨false,45953329819⟩⟩, ⟨⟨true,4647432466⟩,⟨true,4638150790⟩⟩,
        ⟨⟨false,478153818⟩,⟨false,479375053⟩⟩, ⟨⟨true,50261683⟩,⟨true,50105935⟩⟩,
        ⟨⟨false,5322019⟩,⟨false,5341635⟩⟩, ⟨⟨true,574151⟩,⟨true,571589⟩⟩,
        ⟨⟨false,61896⟩,⟨false,62364⟩⟩, ⟨⟨true,6905⟩,⟨true,6677⟩⟩,
        ⟨⟨false,652⟩,⟨false,853⟩⟩, ⟨⟨true,194⟩,⟨true,0⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5332181314987⟩,⟨false,5333660149411⟩⟩, [
        ⟨⟨false,5308563250040⟩,⟨false,5310058940364⟩⟩,
        ⟨⟨true,489209282704⟩,⟨true,488770926559⟩⟩,
        ⟨⟨false,47064309554⟩,⟨false,47133654507⟩⟩, ⟨⟨true,4699471105⟩,⟨true,4689954530⟩⟩,
        ⟨⟨false,479689261⟩,⟨false,480925266⟩⟩, ⟨⟨true,50207121⟩,⟨true,50050655⟩⟩,
        ⟨⟨false,5303761⟩,⟨false,5323415⟩⟩, ⟨⟨true,571489⟩,⟨true,568889⟩⟩,
        ⟨⟨false,61537⟩,⟨false,62053⟩⟩, ⟨⟨true,6896⟩,⟨true,6617⟩⟩,
        ⟨⟨false,632⟩,⟨false,878⟩⟩, ⟨⟨true,226⟩,⟨false,17⟩⟩], [
        ⟨⟨false,5332181314987⟩,⟨false,5333660149411⟩⟩,
        ⟨⟨true,491562812057⟩,⟨true,491124664026⟩⟩,
        ⟨⟨false,47305067193⟩,⟨false,47374534779⟩⟩, ⟨⟨true,4724620679⟩,⟨true,4715076619⟩⟩,
        ⟨⟨false,482351574⟩,⟨false,483592015⟩⟩, ⟨⟨true,50493382⟩,⟨true,50336274⟩⟩,
        ⟨⟨false,5334712⟩,⟨false,5354448⟩⟩, ⟨⟨true,574884⟩,⟨true,572271⟩⟩,
        ⟨⟨false,61911⟩,⟨false,62427⟩⟩, ⟨⟨true,6937⟩,⟨true,6661⟩⟩,
        ⟨⟨false,636⟩,⟨false,885⟩⟩, ⟨⟨true,226⟩,⟨false,16⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5677401591799⟩,⟨false,5678928659542⟩⟩, [
        ⟨⟨false,5653520105008⟩,⟨false,5655064620877⟩⟩,
        ⟨⟨true,502610544337⟩,⟨true,502151098150⟩⟩,
        ⟨⟨false,47589543232⟩,⟨false,47660504077⟩⟩, ⟨⟨true,4720421683⟩,⟨true,4710808264⟩⟩,
        ⟨⟨false,480526115⟩,⟨false,481767397⟩⟩, ⟨⟨true,50241325⟩,⟨true,50084558⟩⟩,
        ⟨⟨false,5305127⟩,⟨false,5324839⟩⟩, ⟨⟨true,571572⟩,⟨true,568921⟩⟩,
        ⟨⟨false,61521⟩,⟨false,62085⟩⟩, ⟨⟨true,6928⟩,⟨true,6601⟩⟩,
        ⟨⟨false,616⟩,⟨false,910⟩⟩, ⟨⟨true,258⟩,⟨false,33⟩⟩], [
        ⟨⟨false,5677401591799⟩,⟨false,5678928659542⟩⟩,
        ⟨⟨true,504974525636⟩,⟨true,504515294300⟩⟩,
        ⟨⟨false,47830720578⟩,⟨false,47901804480⟩⟩, ⟨⟨true,4745588312⟩,⟨true,4735947364⟩⟩,
        ⟨⟨false,483189120⟩,⟨false,484434847⟩⟩, ⟨⟨true,50527615⟩,⟨true,50370205⟩⟩,
        ⟨⟨false,5336078⟩,⟨false,5355872⟩⟩, ⟨⟨true,574967⟩,⟨true,572304⟩⟩,
        ⟨⟨false,61895⟩,⟨false,62459⟩⟩, ⟨⟨true,6969⟩,⟨true,6645⟩⟩,
        ⟨⟨false,620⟩,⟨false,917⟩⟩, ⟨⟨true,258⟩,⟨false,32⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5918266490696⟩,⟨false,5919818105401⟩⟩, [
        ⟨⟨false,5894313610698⟩,⟨false,5895882929631⟩⟩,
        ⟨⟨true,508384087783⟩,⟨true,507910647628⟩⟩,
        ⟨⟨false,47731703666⟩,⟨false,47803357144⟩⟩, ⟨⟨true,4724056769⟩,⟨true,4714416507⟩⟩,
        ⟨⟨false,480619920⟩,⟨false,481862187⟩⟩, ⟨⟨true,50243868⟩,⟨true,50087028⟩⟩,
        ⟨⟨false,5305170⟩,⟨false,5324931⟩⟩, ⟨⟨true,571604⟩,⟨true,568905⟩⟩,
        ⟨⟨false,61505⟩,⟨false,62117⟩⟩, ⟨⟨true,6960⟩,⟨true,6585⟩⟩,
        ⟨⟨false,600⟩,⟨false,942⟩⟩, ⟨⟨true,290⟩,⟨false,49⟩⟩], [
        ⟨⟨false,5918266490696⟩,⟨false,5919818105401⟩⟩,
        ⟨⟨true,510749879441⟩,⟨true,510276655695⟩⟩,
        ⟨⟨false,47972928123⟩,⟨false,48044704749⟩⟩, ⟨⟨true,4749224658⟩,⟨true,4739556855⟩⟩,
        ⟨⟨false,483282958⟩,⟨false,484529671⟩⟩, ⟨⟨true,50530159⟩,⟨true,50372675⟩⟩,
        ⟨⟨false,5336121⟩,⟨false,5355964⟩⟩, ⟨⟨true,574999⟩,⟨true,572288⟩⟩,
        ⟨⟨false,61879⟩,⟨false,62491⟩⟩, ⟨⟨true,7001⟩,⟨true,6629⟩⟩,
        ⟨⟨false,604⟩,⟨false,949⟩⟩, ⟨⟨true,290⟩,⟨false,48⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6084927165465⟩,⟨false,6086489471977⟩⟩, [
        ⟨⟨false,6060965948815⟩,⟨false,6062546020087⟩⟩,
        ⟨⟨true,509890341176⟩,⟨true,509407529918⟩⟩,
        ⟨⟨false,47748219063⟩,⟨false,47820066021⟩⟩, ⟨⟨true,4724262032⟩,⟨true,4714618227⟩⟩,
        ⟨⟨false,480622513⟩,⟨false,481864878⟩⟩, ⟨⟨true,50243931⟩,⟨true,50087042⟩⟩,
        ⟨⟨false,5305154⟩,⟨false,5324963⟩⟩, ⟨⟨true,571636⟩,⟨true,568889⟩⟩,
        ⟨⟨false,61489⟩,⟨false,62149⟩⟩, ⟨⟨true,6992⟩,⟨true,6569⟩⟩,
        ⟨⟨false,584⟩,⟨false,974⟩⟩, ⟨⟨true,322⟩,⟨false,65⟩⟩], [
        ⟨⟨false,6084927165465⟩,⟨false,6086489471977⟩⟩,
        ⟨⟨true,512256234569⟩,⟨true,511773639745⟩⟩,
        ⟨⟨false,47989444834⟩,⟨false,48061414949⟩⟩, ⟨⟨true,4749429939⟩,⟨true,4739758592⟩⟩,
        ⟨⟨false,483285552⟩,⟨false,484532362⟩⟩, ⟨⟨true,50530222⟩,⟨true,50372689⟩⟩,
        ⟨⟨false,5336105⟩,⟨false,5355996⟩⟩, ⟨⟨true,575031⟩,⟨true,572272⟩⟩,
        ⟨⟨false,61863⟩,⟨false,62523⟩⟩, ⟨⟨true,7033⟩,⟨true,6613⟩⟩,
        ⟨⟨false,588⟩,⟨false,981⟩⟩, ⟨⟨true,322⟩,⟨false,64⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6199285296682⟩,⟨false,6200854897206⟩⟩, [
        ⟨⟨false,6175320942947⟩,⟨false,6176908338727⟩⟩,
        ⟨⟨true,509207984888⟩,⟨true,508718815739⟩⟩,
        ⟨⟨false,47754419972⟩,⟨false,47826352147⟩⟩, ⟨⟨true,4724198426⟩,⟨true,4714553334⟩⟩,
        ⟨⟨false,480623195⟩,⟨false,481865618⟩⟩, ⟨⟨true,50243944⟩,⟨true,50087007⟩⟩,
        ⟨⟨false,5305138⟩,⟨false,5324995⟩⟩, ⟨⟨true,571653⟩,⟨true,568858⟩⟩,
        ⟨⟨false,61473⟩,⟨false,62181⟩⟩, ⟨⟨true,7009⟩,⟨true,6538⟩⟩,
        ⟨⟨false,568⟩,⟨false,1006⟩⟩, ⟨⟨true,339⟩,⟨false,96⟩⟩], [
        ⟨⟨false,6199285296682⟩,⟨false,6200854897206⟩⟩,
        ⟨⟨true,511573846013⟩,⟨true,511084893583⟩⟩,
        ⟨⟨false,47995646095⟩,⟨false,48067701427⟩⟩, ⟨⟨true,4749366330⟩,⟨true,4739693695⟩⟩,
        ⟨⟨false,483286234⟩,⟨false,484533102⟩⟩, ⟨⟨true,50530235⟩,⟨true,50372654⟩⟩,
        ⟨⟨false,5336089⟩,⟨false,5356028⟩⟩, ⟨⟨true,575048⟩,⟨true,572241⟩⟩,
        ⟨⟨false,61847⟩,⟨false,62555⟩⟩, ⟨⟨true,7050⟩,⟨true,6582⟩⟩,
        ⟨⟨false,572⟩,⟨false,1013⟩⟩, ⟨⟨true,339⟩,⟨false,95⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6277102234794⟩,⟨false,6278680079639⟩⟩, [
        ⟨⟨false,6253119840767⟩,⟨false,6254715565026⟩⟩,
        ⟨⟨true,507571169574⟩,⟨true,507077624599⟩⟩,
        ⟨⟨false,47790323880⟩,⟨false,47862431427⟩⟩, ⟨⟨true,4723380720⟩,⟨true,4713729513⟩⟩,
        ⟨⟨false,480642430⟩,⟨false,481885073⟩⟩, ⟨⟨true,50243502⟩,⟨true,50086514⟩⟩,
        ⟨⟨false,5305128⟩,⟨false,5325033⟩⟩, ⟨⟨true,571669⟩,⟨true,568826⟩⟩,
        ⟨⟨false,61457⟩,⟨false,62213⟩⟩, ⟨⟨true,7025⟩,⟨true,6506⟩⟩,
        ⟨⟨false,552⟩,⟨false,1038⟩⟩, ⟨⟨true,355⟩,⟨false,128⟩⟩], [
        ⟨⟨false,6277102234794⟩,⟨false,6278680079639⟩⟩,
        ⟨⟨true,509936619708⟩,⟨true,509443292557⟩⟩,
        ⟨⟨false,48031559674⟩,⟨false,48103790379⟩⟩, ⟨⟨true,4748548387⟩,⟨true,4738869640⟩⟩,
        ⟨⟨false,483305476⟩,⟨false,484552563⟩⟩, ⟨⟨true,50529793⟩,⟨true,50372161⟩⟩,
        ⟨⟨false,5336079⟩,⟨false,5356066⟩⟩, ⟨⟨true,575064⟩,⟨true,572209⟩⟩,
        ⟨⟨false,61831⟩,⟨false,62587⟩⟩, ⟨⟨true,7066⟩,⟨true,6550⟩⟩,
        ⟨⟨false,556⟩,⟨false,1045⟩⟩, ⟨⟨true,355⟩,⟨false,127⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6329614840614⟩,⟨false,6331200479335⟩⟩, [
        ⟨⟨false,6305597493274⟩,⟨false,6307201109002⟩⟩,
        ⟨⟨true,505672659174⟩,⟨true,505176066963⟩⟩,
        ⟨⟨false,47860003606⟩,⟨false,47932320711⟩⟩, ⟨⟨true,4720787249⟩,⟨true,4711124600⟩⟩,
        ⟨⟨false,480740240⟩,⟨false,481983500⟩⟩, ⟨⟨true,50239787⟩,⟨true,50082726⟩⟩,
        ⟨⟨false,5305249⟩,⟨false,5325202⟩⟩, ⟨⟨true,571685⟩,⟨true,568794⟩⟩,
        ⟨⟨false,61441⟩,⟨false,62245⟩⟩, ⟨⟨true,7041⟩,⟨true,6474⟩⟩,
        ⟨⟨false,536⟩,⟨false,1070⟩⟩, ⟨⟨true,371⟩,⟨false,160⟩⟩], [
        ⟨⟨false,6329614840614⟩,⟨false,6331200479335⟩⟩,
        ⟨⟨true,508036808351⟩,⟨true,507540435754⟩⟩,
        ⟨⟨false,48101288483⟩,⟨false,48173728735⟩⟩, ⟨⟨true,4745953040⟩,⟨true,4736262846⟩⟩,
        ⟨⟨false,483403355⟩,⟨false,484651063⟩⟩, ⟨⟨true,50526076⟩,⟨true,50368368⟩⟩,
        ⟨⟨false,5336200⟩,⟨false,5356235⟩⟩, ⟨⟨true,575080⟩,⟨true,572177⟩⟩,
        ⟨⟨false,61815⟩,⟨false,62619⟩⟩, ⟨⟨true,7082⟩,⟨true,6518⟩⟩,
        ⟨⟨false,540⟩,⟨false,1077⟩⟩, ⟨⟨true,371⟩,⟨false,159⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6364757558207⟩,⟨false,6366349916379⟩⟩, [
        ⟨⟨false,6340693419471⟩,⟨false,6342303844685⟩⟩,
        ⟨⟨true,503869371661⟩,⟨true,503370635755⟩⟩,
        ⟨⟨false,47953328931⟩,⟨false,48025852924⟩⟩, ⟨⟨true,4715922612⟩,⟨true,4706244458⟩⟩,
        ⟨⟨false,480995578⟩,⟨false,482239941⟩⟩, ⟨⟨true,50226314⟩,⟨true,50069139⟩⟩,
        ⟨⟨false,5305944⟩,⟨false,5325949⟩⟩, ⟨⟨true,571670⟩,⟨true,568731⟩⟩,
        ⟨⟨false,61425⟩,⟨false,62277⟩⟩, ⟨⟨true,7057⟩,⟨true,6442⟩⟩,
        ⟨⟨false,520⟩,⟨false,1102⟩⟩, ⟨⟨true,387⟩,⟨false,192⟩⟩], [
        ⟨⟨false,6364757558207⟩,⟨false,6366349916379⟩⟩,
        ⟨⟨true,506231081914⟩,⟨true,505732567700⟩⟩,
        ⟨⟨false,48194741839⟩,⟨false,48267388983⟩⟩, ⟨⟨true,4741081637⟩,⟨true,4731375931⟩⟩,
        ⟨⟨false,483659052⟩,⟨false,484907865⟩⟩, ⟨⟨true,50512585⟩,⟨true,50354758⟩⟩,
        ⟨⟨false,5336897⟩,⟨false,5356982⟩⟩, ⟨⟨true,575065⟩,⟨true,572114⟩⟩,
        ⟨⟨false,61799⟩,⟨false,62651⟩⟩, ⟨⟨true,7098⟩,⟨true,6486⟩⟩,
        ⟨⟨false,524⟩,⟨false,1109⟩⟩, ⟨⟨true,387⟩,⟨false,191⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6388080829071⟩,⟨false,6389678651937⟩⟩, [
        ⟨⟨false,6363964636134⟩,⟨false,6365580599747⟩⟩,
        ⟨⟨true,502318324882⟩,⟨true,501818069260⟩⟩,
        ⟨⟨false,48057152662⟩,⟨false,48129862411⟩⟩, ⟨⟨true,4708942700⟩,⟨true,4699246645⟩⟩,
        ⟨⟨false,481466827⟩,⟨false,482712787⟩⟩, ⟨⟨true,50194384⟩,⟨true,50037034⟩⟩,
        ⟨⟨false,5308093⟩,⟨false,5328160⟩⟩, ⟨⟨true,571547⟩,⟨true,568557⟩⟩,
        ⟨⟨false,61411⟩,⟨false,62311⟩⟩, ⟨⟨true,7073⟩,⟨true,6410⟩⟩,
        ⟨⟨false,504⟩,⟨false,1134⟩⟩, ⟨⟨true,403⟩,⟨false,224⟩⟩], [
        ⟨⟨false,6388080829071⟩,⟨false,6389678651937⟩⟩,
        ⟨⟨true,504676535708⟩,⟨true,504176503763⟩⟩,
        ⟨⟨false,48298801842⟩,⟨false,48371634786⟩⟩, ⟨⟨true,4734085706⟩,⟨true,4724362085⟩⟩,
        ⟨⟨false,484131389⟩,⟨false,485381803⟩⟩, ⟨⟨true,50480581⟩,⟨true,50322578⟩⟩,
        ⟨⟨false,5339054⟩,⟨false,5359197⟩⟩, ⟨⟨true,574941⟩,⟨true,571939⟩⟩,
        ⟨⟨false,61785⟩,⟨false,62685⟩⟩, ⟨⟨true,7114⟩,⟨true,6454⟩⟩,
        ⟨⟨false,508⟩,⟨false,1141⟩⟩, ⟨⟨true,403⟩,⟨false,223⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6403431448660⟩,⟨false,6405033534563⟩⟩, [
        ⟨⟨false,6379263538679⟩,⟨false,6380883820913⟩⟩,
        ⟨⟨true,501064060075⟩,⟨true,500562711168⟩⟩,
        ⟨⟨false,48160276043⟩,⟨false,48233143590⟩⟩, ⟨⟨true,4700439523⟩,⟨true,4690724980⟩⟩,
        ⟨⟨false,482169981⟩,⟨false,483417933⟩⟩, ⟨⟨true,50136093⟩,⟨true,49978498⟩⟩,
        ⟨⟨false,5312919⟩,⟨false,5333053⟩⟩, ⟨⟨true,571166⟩,⟨true,568127⟩⟩,
        ⟨⟨false,61421⟩,⟨false,62369⟩⟩, ⟨⟨true,7089⟩,⟨true,6378⟩⟩,
        ⟨⟨false,488⟩,⟨false,1166⟩⟩, ⟨⟨true,419⟩,⟨false,256⟩⟩], [
        ⟨⟨false,6403431448660⟩,⟨false,6405033534563⟩⟩,
        ⟨⟨true,503418006453⟩,⟨true,502916883084⟩⟩,
        ⟨⟨false,48402277867⟩,⟨false,48475268686⟩⟩, ⟨⟨true,4725553283⟩,⟨true,4715811149⟩⟩,
        ⟨⟨false,484836974⟩,⟨false,486089384⟩⟩, ⟨⟨true,50422086⟩,⟨true,50263838⟩⟩,
        ⟨⟨false,5343897⟩,⟨false,5364107⟩⟩, ⟨⟨true,574560⟩,⟨true,571506⟩⟩,
        ⟨⟨false,61795⟩,⟨false,62743⟩⟩, ⟨⟨true,7130⟩,⟨true,6422⟩⟩,
        ⟨⟨false,492⟩,⟨false,1173⟩⟩, ⟨⟨true,419⟩,⟨false,255⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6413450917561⟩,⟨false,6415056224046⟩⟩, [
        ⟨⟨false,6389235464137⟩,⟨false,6390859006169⟩⟩,
        ⟨⟨true,500092994976⟩,⟨true,499590846625⟩⟩,
        ⟨⟨false,48255031525⟩,⟨false,48328028280⟩⟩, ⟨⟨true,4691174330⟩,⟨true,4681442028⟩⟩,
        ⟨⟨false,483077802⟩,⟨false,484327994⟩⟩, ⟨⟨true,50046981⟩,⟨true,49889075⟩⟩,
        ⟨⟨false,5321666⟩,⟨false,5341878⟩⟩, ⟨⟨true,570325⟩,⟨true,567233⟩⟩,
        ⟨⟨false,61482⟩,⟨false,62478⟩⟩, ⟨⟨true,7105⟩,⟨true,6346⟩⟩,
        ⟨⟨false,472⟩,⟨false,1198⟩⟩, ⟨⟨true,435⟩,⟨false,288⟩⟩], [
        ⟨⟨false,6413450917561⟩,⟨false,6415056224046⟩⟩,
        ⟨⟨true,502442292450⟩,⟨true,501940371025⟩⟩,
        ⟨⟨false,48497488850⟩,⟨false,48570609012⟩⟩, ⟨⟨true,4716243368⟩,⟨true,4706483436⟩⟩,
        ⟨⟨false,485749194⟩,⟨false,487003850⟩⟩, ⟨⟨true,50332540⟩,⟨true,50173982⟩⟩,
        ⟨⟨false,5352686⟩,⟨false,5372974⟩⟩, ⟨⟨true,573714⟩,⟨true,570609⟩⟩,
        ⟨⟨false,61856⟩,⟨false,62852⟩⟩, ⟨⟨true,7146⟩,⟨true,6390⟩⟩,
        ⟨⟨false,476⟩,⟨false,1205⟩⟩, ⟨⟨true,435⟩,⟨false,287⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6419936452926⟩,⟨false,6421544129653⟩⟩, [
        ⟨⟨false,6395679739558⟩,⟨false,6397305677816⟩⟩,
        ⟨⟨true,499365833446⟩,⟨true,498863102926⟩⟩,
        ⟨⟨false,48337209512⟩,⟨false,48410309198⟩⟩, ⟨⟨true,4681872963⟩,⟨true,4672124503⟩⟩,
        ⟨⟨false,484132207⟩,⟨false,485384763⟩⟩, ⟨⟨true,49927288⟩,⟨true,49769018⟩⟩,
        ⟨⟨false,5335256⟩,⟨false,5355558⟩⟩, ⟨⟨true,568800⟩,⟨true,565652⟩⟩,
        ⟨⟨false,61636⟩,⟨false,62680⟩⟩, ⟨⟨true,7109⟩,⟨true,6302⟩⟩,
        ⟨⟨false,456⟩,⟨false,1230⟩⟩, ⟨⟨true,451⟩,⟨false,320⟩⟩], [
        ⟨⟨false,6419936452926⟩,⟨false,6421544129653⟩⟩,
        ⟨⟨true,501710460768⟩,⟨true,501207957999⟩⟩,
        ⟨⟨false,48580196252⟩,⟨false,48653419520⟩⟩, ⟨⟨true,4706881890⟩,⟨true,4697105755⟩⟩,
        ⟨⟨false,486810433⟩,⟨false,488067460⟩⟩, ⟨⟨true,50212067⟩,⟨true,50053143⟩⟩,
        ⟨⟨false,5366365⟩,⟨false,5386742⟩⟩, ⟨⟨true,572178⟩,⟨true,569020⟩⟩,
        ⟨⟨false,62010⟩,⟨false,63054⟩⟩, ⟨⟨true,7150⟩,⟨true,6346⟩⟩,
        ⟨⟨false,460⟩,⟨false,1237⟩⟩, ⟨⟨true,451⟩,⟨false,319⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5107049897300⟩,⟨false,5113199868821⟩⟩, [
        ⟨⟨false,5076918620326⟩,⟨false,5083073566364⟩⟩,
        ⟨⟨true,552622062311⟩,⟨true,551528408977⟩⟩,
        ⟨⟨false,59995770593⟩,⟨false,60161608780⟩⟩, ⟨⟨true,6558345683⟩,⟨true,6535106124⟩⟩,
        ⟨⟨false,712782879⟩,⟨false,715889845⟩⟩, ⟨⟨true,78247020⟩,⟨true,77844323⟩⟩,
        ⟨⟨false,8512418⟩,⟨false,8563505⟩⟩, ⟨⟨true,938415⟩,⟨true,932008⟩⟩,
        ⟨⟨false,102154⟩,⟨false,102977⟩⟩, ⟨⟨true,11330⟩,⟨true,11194⟩⟩,
        ⟨⟨false,1207⟩,⟨false,1269⟩⟩, ⟨⟨true,163⟩,⟨true,110⟩⟩], [
        ⟨⟨false,5107049897300⟩,⟨false,5113199868821⟩⟩,
        ⟨⟨true,555906221870⟩,⟨true,554810516746⟩⟩,
        ⟨⟨false,60353752244⟩,⟨false,60520100893⟩⟩, ⟨⟨true,6597529297⟩,⟨true,6574202264⟩⟩,
        ⟨⟨false,717058149⟩,⟨false,720178202⟩⟩, ⟨⟨true,78716946⟩,⟨true,78312427⟩⟩,
        ⟨⟨false,8563733⟩,⟨false,8615064⟩⟩, ⟨⟨true,944079⟩,⟨true,937642⟩⟩,
        ⟨⟨false,102775⟩,⟨false,103599⟩⟩, ⟨⟨true,11401⟩,⟨true,11260⟩⟩,
        ⟨⟨false,1213⟩,⟨false,1279⟩⟩, ⟨⟨true,164⟩,⟨true,110⟩⟩, ⟨⟨true,12⟩,⟨false,42⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8352585445834⟩,⟨false,8362161073345⟩⟩, [
        ⟨⟨false,8307896388060⟩,⟨false,8317483109927⟩⟩,
        ⟨⟨true,859050656093⟩,⟨true,857375480299⟩⟩,
        ⟨⟨false,88999492470⟩,⟨false,89245216250⟩⟩, ⟨⟨true,9323647050⟩,⟨true,9290429810⟩⟩,
        ⟨⟨false,974993309⟩,⟨false,979280827⟩⟩, ⟨⟨true,103378121⟩,⟨true,102840471⟩⟩,
        ⟨⟨false,10899272⟩,⟨false,10965450⟩⟩, ⟨⟨true,1168381⟩,⟨true,1160289⟩⟩,
        ⟨⟨false,124009⟩,⟨false,125046⟩⟩, ⟨⟨true,13472⟩,⟨true,13267⟩⟩,
        ⟨⟨false,1384⟩,⟨false,1498⟩⟩, ⟨⟨true,208⟩,⟨true,103⟩⟩], [
        ⟨⟨false,8352585445834⟩,⟨false,8362161073345⟩⟩,
        ⟨⟨true,863718415412⟩,⟨true,862040572383⟩⟩,
        ⟨⟨false,89489086828⟩,⟨false,89735495341⟩⟩, ⟨⟨true,9375405034⟩,⟨true,9342072504⟩⟩,
        ⟨⟨false,980466651⟩,⟨false,984771001⟩⟩, ⟨⟨true,103963104⟩,⟨true,103423169⟩⟩,
        ⟨⟨false,10961566⟩,⟨false,11028041⟩⟩, ⟨⟨true,1175105⟩,⟨true,1166975⟩⟩,
        ⟨⟨false,124731⟩,⟨false,125767⟩⟩, ⟨⟨true,13552⟩,⟨true,13347⟩⟩,
        ⟨⟨false,1391⟩,⟨false,1511⟩⟩, ⟨⟨true,209⟩,⟨true,103⟩⟩, ⟨⟨true,28⟩,⟨false,74⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10397882008608⟩,⟨false,10409312417660⟩⟩, [
        ⟨⟨false,10346530858721⟩,⟨false,10357977130496⟩⟩,
        ⟨⟨true,1023680763815⟩,⟨true,1021702205183⟩⟩,
        ⟨⟨false,102278422335⟩,⟨false,102561310782⟩⟩,
        ⟨⟨true,10403391839⟩,⟨true,10366119186⟩⟩, ⟨⟨false,1062342656⟩,⟨false,1067046009⟩⟩,
        ⟨⟨true,110528989⟩,⟨true,109950284⟩⟩, ⟨⟨false,11479300⟩,⟨false,11549456⟩⟩,
        ⟨⟨true,1216197⟩,⟨true,1207703⟩⟩, ⟨⟨false,127873⟩,⟨false,128991⟩⟩,
        ⟨⟨true,13819⟩,⟨true,13561⟩⟩, ⟨⟨false,1385⟩,⟨false,1548⟩⟩, ⟨⟨true,240⟩,⟨true,87⟩⟩], [
        ⟨⟨false,10397882008608⟩,⟨false,10409312417660⟩⟩,
        ⟨⟨true,1028888341905⟩,⟨true,1026906978519⟩⟩,
        ⟨⟨false,102811840809⟩,⟨false,103095468489⟩⟩,
        ⟨⟨true,10458724958⟩,⟨true,10421328984⟩⟩, ⟨⟨false,1068107014⟩,⟨false,1072828157⟩⟩,
        ⟨⟨true,111137872⟩,⟨true,110556776⟩⟩, ⟨⟨false,11543544⟩,⟨false,11614002⟩⟩,
        ⟨⟨true,1223083⟩,⟨true,1214550⟩⟩, ⟨⟨false,128607⟩,⟨false,129725⟩⟩,
        ⟨⟨true,13900⟩,⟨true,13645⟩⟩, ⟨⟨false,1392⟩,⟨false,1561⟩⟩, ⟨⟨true,241⟩,⟨true,87⟩⟩,
        ⟨⟨true,44⟩,⟨false,106⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11676026211325⟩,⟨false,11688425804709⟩⟩, [
        ⟨⟨false,11621838300759⟩,⟨false,11634256826348⟩⟩,
        ⟨⟨true,1108607289584⟩,⟨true,1106472976050⟩⟩,
        ⟨⟨false,107934184366⟩,⟨false,108233692781⟩⟩,
        ⟨⟨true,10783649429⟩,⟨true,10744836753⟩⟩, ⟨⟨false,1087792121⟩,⟨false,1092628379⟩⟩,
        ⟨⟨true,112256066⟩,⟨true,111666345⟩⟩, ⟨⟨false,11595384⟩,⟨false,11666457⟩⟩,
        ⟨⟨true,1224166⟩,⟨true,1215563⟩⟩, ⟨⟨false,128385⟩,⟨false,129558⟩⟩,
        ⟨⟨true,13880⟩,⟨true,13573⟩⟩, ⟨⟨false,1369⟩,⟨false,1580⟩⟩, ⟨⟨true,272⟩,⟨true,71⟩⟩], [
        ⟨⟨false,11676026211325⟩,⟨false,11688425804709⟩⟩,
        ⟨⟨true,1114004830958⟩,⟨true,1111867703753⟩⟩,
        ⟨⟨false,108480367673⟩,⟨false,108780630661⟩⟩,
        ⟨⟨true,10839845346⟩,⟨true,10800907297⟩⟩, ⟨⟨false,1093614710⟩,⟨false,1098468970⟩⟩,
        ⟨⟨true,112868923⟩,⟨true,112276790⟩⟩, ⟨⟨false,11659896⟩,⟨false,11731275⟩⟩,
        ⟨⟨true,1231069⟩,⟨true,1222429⟩⟩, ⟨⟨false,129119⟩,⟨false,130293⟩⟩,
        ⟨⟨true,13961⟩,⟨true,13657⟩⟩, ⟨⟨false,1376⟩,⟨false,1593⟩⟩, ⟨⟨true,273⟩,⟨true,71⟩⟩,
        ⟨⟨true,60⟩,⟨false,138⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12468084362085⟩,⟨false,12480966925192⟩⟩, [
        ⟨⟨false,12412806595865⟩,⟨false,12425709794629⟩⟩,
        ⟨⟨true,1150018109902⟩,⟨true,1147804990531⟩⟩,
        ⟨⟨false,110107139654⟩,⟨false,110413689597⟩⟩,
        ⟨⟨true,10899092761⟩,⟨true,10859749756⟩⟩, ⟨⟨false,1093903572⟩,⟨false,1098776715⟩⟩,
        ⟨⟨true,112585321⟩,⟨true,111993121⟩⟩, ⟨⟨false,11612930⟩,⟨false,11684196⟩⟩,
        ⟨⟨true,1225148⟩,⟨true,1216488⟩⟩, ⟨⟨false,128413⟩,⟨false,129634⟩⟩,
        ⟨⟨true,13912⟩,⟨true,13557⟩⟩, ⟨⟨false,1353⟩,⟨false,1612⟩⟩, ⟨⟨true,304⟩,⟨true,55⟩⟩], [
        ⟨⟨false,12468084362085⟩,⟨false,12480966925192⟩⟩,
        ⟨⟨true,1155473276020⟩,⟨true,1153257353460⟩⟩,
        ⟨⟨false,110656388206⟩,⟨false,110963696512⟩⟩,
        ⟨⟨true,10955453025⟩,⟨true,10915984206⟩⟩, ⟨⟨false,1099734971⟩,⟨false,1104626152⟩⟩,
        ⟨⟨true,113198659⟩,⟨true,112604042⟩⟩, ⟨⟨false,11677470⟩,⟨false,11749040⟩⟩,
        ⟨⟨true,1232053⟩,⟨true,1223355⟩⟩, ⟨⟨false,129147⟩,⟨false,130369⟩⟩,
        ⟨⟨true,13993⟩,⟨true,13641⟩⟩, ⟨⟨false,1360⟩,⟨false,1625⟩⟩, ⟨⟨true,305⟩,⟨true,55⟩⟩,
        ⟨⟨true,76⟩,⟨false,170⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12954814150484⟩,⟨false,12967921253998⟩⟩, [
        ⟨⟨false,12899180664521⟩,⟨false,12912309214039⟩⟩,
        ⟨⟨true,1168519873968⟩,⟨true,1166267203285⟩⟩,
        ⟨⟨false,110816119827⟩,⟨false,111125426446⟩⟩,
        ⟨⟨true,10926776588⟩,⟨true,10887276604⟩⟩, ⟨⟨false,1094983363⟩,⟨false,1099864729⟩⟩,
        ⟨⟨true,112628509⟩,⟨true,112035869⟩⟩, ⟨⟨false,11614616⟩,⟨false,11685947⟩⟩,
        ⟨⟨true,1225242⟩,⟨true,1216533⟩⟩, ⟨⟨false,128397⟩,⟨false,129666⟩⟩,
        ⟨⟨true,13944⟩,⟨true,13541⟩⟩, ⟨⟨false,1337⟩,⟨false,1644⟩⟩, ⟨⟨true,336⟩,⟨true,39⟩⟩], [
        ⟨⟨false,12954814150484⟩,⟨false,12967921253998⟩⟩,
        ⟨⟨true,1173988845071⟩,⟨true,1171733377234⟩⟩,
        ⟨⟨false,111365910146⟩,⟨false,111675975924⟩⟩,
        ⟨⟨true,10983158379⟩,⟨true,10943532510⟩⟩, ⟨⟨false,1100815618⟩,⟨false,1105715030⟩⟩,
        ⟨⟨true,113241881⟩,⟨true,112646824⟩⟩, ⟨⟨false,11679158⟩,⟨false,11750795⟩⟩,
        ⟨⟨true,1232147⟩,⟨true,1223400⟩⟩, ⟨⟨false,129131⟩,⟨false,130401⟩⟩,
        ⟨⟨true,14025⟩,⟨true,13625⟩⟩, ⟨⟨false,1344⟩,⟨false,1657⟩⟩, ⟨⟨true,337⟩,⟨true,39⟩⟩,
        ⟨⟨true,92⟩,⟨false,202⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13251415027002⟩,⟨false,13264614952304⟩⟩, [
        ⟨⟨false,13195696167075⟩,⟨false,13208917845315⟩⟩,
        ⟨⟨true,1175532508779⟩,⟨true,1173259906319⟩⟩,
        ⟨⟨false,110986065696⟩,⟨false,111296308267⟩⟩,
        ⟨⟨true,10931053470⟩,⟨true,10891518300⟩⟩, ⟨⟨false,1095091677⟩,⟨false,1099974291⟩⟩,
        ⟨⟨true,112631390⟩,⟨true,112038672⟩⟩, ⟨⟨false,11614667⟩,⟨false,11686049⟩⟩,
        ⟨⟨true,1225274⟩,⟨true,1216517⟩⟩, ⟨⟨false,128381⟩,⟨false,129698⟩⟩,
        ⟨⟨true,13976⟩,⟨true,13525⟩⟩, ⟨⟨false,1321⟩,⟨false,1676⟩⟩, ⟨⟨true,368⟩,⟨true,23⟩⟩], [
        ⟨⟨false,13251415027002⟩,⟨false,13264614952304⟩⟩,
        ⟨⟨true,1181003609147⟩,⟨true,1178728210980⟩⟩,
        ⟨⟨false,111535910429⟩,⟨false,111846912287⟩⟩,
        ⟨⟨true,10987436682⟩,⟨true,10947775626⟩⟩, ⟨⟨false,1100923968⟩,⟨false,1105824629⟩⟩,
        ⟨⟨true,113244762⟩,⟨true,112649628⟩⟩, ⟨⟨false,11679209⟩,⟨false,11750897⟩⟩,
        ⟨⟨true,1232179⟩,⟨true,1223384⟩⟩, ⟨⟨false,129115⟩,⟨false,130433⟩⟩,
        ⟨⟨true,14057⟩,⟨true,13609⟩⟩, ⟨⟨false,1328⟩,⟨false,1689⟩⟩, ⟨⟨true,369⟩,⟨true,23⟩⟩,
        ⟨⟨true,108⟩,⟨false,234⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13430644974553⟩,⟨false,13443874409591⟩⟩, [
        ⟨⟨false,13374917025141⟩,⟨false,13388168276450⟩⟩,
        ⟨⟨true,1177178624026⟩,⟨true,1174895740746⟩⟩,
        ⟨⟨false,111004073757⟩,⟨false,111314530128⟩⟩,
        ⟨⟨true,10931275574⟩,⟨true,10891736512⟩⟩, ⟨⟨false,1095094453⟩,⟨false,1099977171⟩⟩,
        ⟨⟨true,112631456⟩,⟨true,112038688⟩⟩, ⟨⟨false,11614651⟩,⟨false,11686081⟩⟩,
        ⟨⟨true,1225306⟩,⟨true,1216501⟩⟩, ⟨⟨false,128365⟩,⟨false,129730⟩⟩,
        ⟨⟨true,14008⟩,⟨true,13509⟩⟩, ⟨⟨false,1305⟩,⟨false,1708⟩⟩, ⟨⟨true,400⟩,⟨true,7⟩⟩], [
        ⟨⟨false,13430644974553⟩,⟨false,13443874409591⟩⟩,
        ⟨⟨true,1182649834480⟩,⟨true,1180364155489⟩⟩,
        ⟨⟨false,111553919902⟩,⟨false,111865135567⟩⟩,
        ⟨⟨true,10987658804⟩,⟨true,10947993856⟩⟩, ⟨⟨false,1100926744⟩,⟨false,1105827509⟩⟩,
        ⟨⟨true,113244828⟩,⟨true,112649644⟩⟩, ⟨⟨false,11679193⟩,⟨false,11750929⟩⟩,
        ⟨⟨true,1232211⟩,⟨true,1223368⟩⟩, ⟨⟨false,129099⟩,⟨false,130465⟩⟩,
        ⟨⟨true,14089⟩,⟨true,13593⟩⟩, ⟨⟨false,1312⟩,⟨false,1721⟩⟩, ⟨⟨true,401⟩,⟨true,7⟩⟩,
        ⟨⟨true,124⟩,⟨false,266⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13538037041733⟩,⟨false,13551283158648⟩⟩, [
        ⟨⟨false,13482306588627⟩,⟨false,13495574547627⟩⟩,
        ⟨⟨true,1176603686602⟩,⟨true,1174314837308⟩⟩,
        ⟨⟨false,111009019299⟩,⟨false,111319547526⟩⟩,
        ⟨⟨true,10931227716⟩,⟨true,10891687634⟩⟩, ⟨⟨false,1095094933⟩,⟨false,1099977708⟩⟩,
        ⟨⟨true,112631471⟩,⟨true,112038655⟩⟩, ⟨⟨false,11614635⟩,⟨false,11686113⟩⟩,
        ⟨⟨true,1225323⟩,⟨true,1216470⟩⟩, ⟨⟨false,128349⟩,⟨false,129762⟩⟩,
        ⟨⟨true,14025⟩,⟨true,13478⟩⟩, ⟨⟨false,1289⟩,⟨false,1740⟩⟩, ⟨⟨true,417⟩,⟨false,24⟩⟩], [
        ⟨⟨false,13538037041733⟩,⟨false,13551283158648⟩⟩,
        ⟨⟨true,1182074872758⟩,⟨true,1179783227981⟩⟩,
        ⟨⟨false,111558865695⟩,⟨false,111870153221⟩⟩,
        ⟨⟨true,10987610945⟩,⟨true,10947944975⟩⟩, ⟨⟨false,1100927224⟩,⟨false,1105828046⟩⟩,
        ⟨⟨true,113244843⟩,⟨true,112649611⟩⟩, ⟨⟨false,11679177⟩,⟨false,11750961⟩⟩,
        ⟨⟨true,1232228⟩,⟨true,1223337⟩⟩, ⟨⟨false,129083⟩,⟨false,130497⟩⟩,
        ⟨⟨true,14106⟩,⟨true,13562⟩⟩, ⟨⟨false,1296⟩,⟨false,1753⟩⟩, ⟨⟨true,418⟩,⟨false,24⟩⟩,
        ⟨⟨true,140⟩,⟨false,298⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13601841511963⟩,⟨false,13615107634848⟩⟩, [
        ⟨⟨false,13546097706221⟩,⟨false,13559385738971⟩⟩,
        ⟨⟨true,1175329899636⟩,⟨true,1173037055711⟩⟩,
        ⟨⟨false,111035579105⟩,⟨false,111346256244⟩⟩,
        ⟨⟨true,10930651738⟩,⟨true,10891106847⟩⟩, ⟨⟨false,1095107846⟩,⟨false,1099990800⟩⟩,
        ⟨⟨true,112631195⟩,⟨true,112038328⟩⟩, ⟨⟨false,11614621⟩,⟨false,11686147⟩⟩,
        ⟨⟨true,1225339⟩,⟨true,1216438⟩⟩, ⟨⟨false,128333⟩,⟨false,129794⟩⟩,
        ⟨⟨true,14041⟩,⟨true,13446⟩⟩, ⟨⟨false,1273⟩,⟨false,1772⟩⟩, ⟨⟨true,433⟩,⟨false,56⟩⟩], [
        ⟨⟨false,13601841511963⟩,⟨false,13615107634848⟩⟩,
        ⟨⟨true,1180800796177⟩,⟨true,1178505157544⟩⟩,
        ⟨⟨false,111585432004⟩,⟨false,111896868440⟩⟩,
        ⟨⟨true,10987034818⟩,⟨true,10947364039⟩⟩, ⟨⟨false,1100940143⟩,⟨false,1105841144⟩⟩,
        ⟨⟨true,113244567⟩,⟨true,112649284⟩⟩, ⟨⟨false,11679163⟩,⟨false,11750995⟩⟩,
        ⟨⟨true,1232244⟩,⟨true,1223305⟩⟩, ⟨⟨false,129067⟩,⟨false,130529⟩⟩,
        ⟨⟨true,14122⟩,⟨true,13530⟩⟩, ⟨⟨false,1280⟩,⟨false,1785⟩⟩, ⟨⟨true,434⟩,⟨false,56⟩⟩,
        ⟨⟨true,156⟩,⟨false,330⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13639432410047⟩,⟨false,13652716434383⟩⟩, [
        ⟨⟨false,13583665618614⟩,⟨false,13596971622425⟩⟩,
        ⟨⟨true,1174027771515⟩,⟨true,1171732136007⟩⟩,
        ⟨⟨false,111081378189⟩,⟨false,111392231086⟩⟩,
        ⟨⟨true,10929017488⟩,⟨true,10889463707⟩⟩, ⟨⟨false,1095166952⟩,⟨false,1100050366⟩⟩,
        ⟨⟨true,112629052⟩,⟨true,112036117⟩⟩, ⟨⟨false,11614678⟩,⟨false,11686252⟩⟩,
        ⟨⟨true,1225355⟩,⟨true,1216406⟩⟩, ⟨⟨false,128317⟩,⟨false,129826⟩⟩,
        ⟨⟨true,14057⟩,⟨true,13414⟩⟩, ⟨⟨false,1257⟩,⟨false,1804⟩⟩, ⟨⟨true,449⟩,⟨false,88⟩⟩], [
        ⟨⟨false,13639432410047⟩,⟨false,13652716434383⟩⟩,
        ⟨⟨true,1179497847916⟩,⟨true,1177199418745⟩⟩,
        ⟨⟨false,111631260762⟩,⟨false,111942872964⟩⟩,
        ⟨⟨true,10985399480⟩,⟨true,10945719810⟩⟩, ⟨⟨false,1100999288⟩,⟨false,1105900752⟩⟩,
        ⟨⟨true,113242423⟩,⟨true,112647071⟩⟩, ⟨⟨false,11679220⟩,⟨false,11751100⟩⟩,
        ⟨⟨true,1232260⟩,⟨true,1223273⟩⟩, ⟨⟨false,129051⟩,⟨false,130561⟩⟩,
        ⟨⟨true,14138⟩,⟨true,13498⟩⟩, ⟨⟨false,1264⟩,⟨false,1817⟩⟩, ⟨⟨true,450⟩,⟨false,88⟩⟩,
        ⟨⟨true,172⟩,⟨false,362⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13661394162118⟩,⟨false,13674692315286⟩⟩, [
        ⟨⟨false,13605600290848⟩,⟨false,13618920478140⟩⟩,
        ⟨⟨true,1172943522279⟩,⟨true,1170645893658⟩⟩,
        ⟨⟨false,111135364004⟩,⟨false,111446386777⟩⟩,
        ⟨⟨true,10926309780⟩,⟨true,10886744083⟩⟩, ⟨⟨false,1095303720⟩,⟨false,1100187942⟩⟩,
        ⟨⟨true,112622116⟩,⟨true,112029086⟩⟩, ⟨⟨false,11615010⟩,⟨false,11686634⟩⟩,
        ⟨⟨true,1225361⟩,⟨true,1216364⟩⟩, ⟨⟨false,128301⟩,⟨false,129858⟩⟩,
        ⟨⟨true,14073⟩,⟨true,13382⟩⟩, ⟨⟨false,1241⟩,⟨false,1836⟩⟩, ⟨⟨true,465⟩,⟨false,120⟩⟩], [
        ⟨⟨false,13661394162118⟩,⟨false,13674692315286⟩⟩,
        ⟨⟨true,1178412240525⟩,⟨true,1176111819143⟩⟩,
        ⟨⟨false,111685315192⟩,⟨false,111997097303⟩⟩,
        ⟨⟨true,10982688280⟩,⟨true,10942996689⟩⟩, ⟨⟨false,1101136234⟩,⟨false,1106038508⟩⟩,
        ⟨⟨true,113235478⟩,⟨true,112640030⟩⟩, ⟨⟨false,11679552⟩,⟨false,11751484⟩⟩,
        ⟨⟨true,1232266⟩,⟨true,1223231⟩⟩, ⟨⟨false,129035⟩,⟨false,130593⟩⟩,
        ⟨⟨true,14154⟩,⟨true,13466⟩⟩, ⟨⟨false,1248⟩,⟨false,1849⟩⟩, ⟨⟨true,466⟩,⟨false,120⟩⟩,
        ⟨⟨true,188⟩,⟨false,394⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13674117584783⟩,⟨false,13687426106456⟩⟩, [
        ⟨⟨false,13618297287212⟩,⟨false,13631627879266⟩⟩,
        ⟨⟨true,1172127394711⟩,⟨true,1169828316058⟩⟩,
        ⟨⟨false,111188049937⟩,⟨false,111499222023⟩⟩,
        ⟨⟨true,10922893663⟩,⟨true,10883314685⟩⟩, ⟨⟨false,1095526172⟩,⟨false,1100411518⟩⟩,
        ⟨⟨true,112607588⟩,⟨true,112014427⟩⟩, ⟨⟨false,11615941⟩,⟨false,11687619⟩⟩,
        ⟨⟨true,1225321⟩,⟨true,1216276⟩⟩, ⟨⟨false,128285⟩,⟨false,129890⟩⟩,
        ⟨⟨true,14089⟩,⟨true,13350⟩⟩, ⟨⟨false,1225⟩,⟨false,1868⟩⟩, ⟨⟨true,481⟩,⟨false,152⟩⟩], [
        ⟨⟨false,13674117584783⟩,⟨false,13687426106456⟩⟩,
        ⟨⟨true,1177594399458⟩,⟨true,1175292528645⟩⟩,
        ⟨⟨false,111738112709⟩,⟨false,112050044220⟩⟩,
        ⟨⟨true,10979264865⟩,⟨true,10939559981⟩⟩, ⟨⟨false,1101359165⟩,⟨false,1106262566⟩⟩,
        ⟨⟨true,113220918⟩,⟨true,112625336⟩⟩, ⟨⟨false,11680486⟩,⟨false,11752471⟩⟩,
        ⟨⟨true,1232226⟩,⟨true,1223143⟩⟩, ⟨⟨false,129019⟩,⟨false,130625⟩⟩,
        ⟨⟨true,14170⟩,⟨true,13434⟩⟩, ⟨⟨false,1232⟩,⟨false,1881⟩⟩, ⟨⟨true,482⟩,⟨false,152⟩⟩,
        ⟨⟨true,204⟩,⟨false,426⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13681427184757⟩,⟨false,13694742949885⟩⟩, [
        ⟨⟨false,13625583890656⟩,⟨false,13638921746673⟩⟩,
        ⟨⟨true,1171550301357⟩,⟨true,1169250171082⟩⟩,
        ⟨⟨false,111233887501⟩,⟨false,111545183299⟩⟩,
        ⟨⟨true,10919242297⟩,⟨true,10879650100⟩⟩, ⟨⟨false,1095817875⟩,⟨false,1100704566⟩⟩,
        ⟨⟨true,112584238⟩,⟨true,111990904⟩⟩, ⟨⟨false,11617794⟩,⟨false,11689533⟩⟩,
        ⟨⟨true,1225194⟩,⟨true,1216098⟩⟩, ⟨⟨false,128272⟩,⟨false,129925⟩⟩,
        ⟨⟨true,14105⟩,⟨true,13318⟩⟩, ⟨⟨false,1209⟩,⟨false,1900⟩⟩, ⟨⟨true,497⟩,⟨false,184⟩⟩], [
        ⟨⟨false,13681427184757⟩,⟨false,13694742949885⟩⟩,
        ⟨⟨true,1177015474161⟩,⟨true,1174712551775⟩⟩,
        ⟨⟨false,111784096628⟩,⟨false,112096151987⟩⟩,
        ⟨⟨true,10975601772⟩,⟨true,10935883650⟩⟩, ⟨⟨false,1101651810⟩,⟨false,1106556558⟩⟩,
        ⟨⟨true,113197492⟩,⟨true,112601735⟩⟩, ⟨⟨false,11682349⟩,⟨false,11754390⟩⟩,
        ⟨⟨true,1232099⟩,⟨true,1222965⟩⟩, ⟨⟨false,129006⟩,⟨false,130660⟩⟩,
        ⟨⟨true,14186⟩,⟨true,13402⟩⟩, ⟨⟨false,1216⟩,⟨false,1913⟩⟩, ⟨⟨true,498⟩,⟨false,184⟩⟩,
        ⟨⟨true,220⟩,⟨false,458⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13685591426665⟩,⟨false,13698912069998⟩⟩, [
        ⟨⟨false,13629729631081⟩,⟨false,13643072374660⟩⟩,
        ⟨⟨true,1171159786640⟩,⟨true,1168858907852⟩⟩,
        ⟨⟨false,111270748939⟩,⟨false,111582143298⟩⟩,
        ⟨⟨true,10915755724⟩,⟨true,10876151328⟩⟩, ⟨⟨false,1096148332⟩,⟨false,1101036476⟩⟩,
        ⟨⟨true,112552871⟩,⟨true,111959330⟩⟩, ⟨⟨false,11620758⟩,⟨false,11692563⟩⟩,
        ⟨⟨true,1224932⟩,⟨true,1215787⟩⟩, ⟨⟨false,128276⟩,⟨false,129977⟩⟩,
        ⟨⟨true,14121⟩,⟨true,13286⟩⟩, ⟨⟨false,1193⟩,⟨false,1932⟩⟩, ⟨⟨true,513⟩,⟨false,216⟩⟩], [
        ⟨⟨false,13685591426665⟩,⟨false,13698912069998⟩⟩,
        ⟨⟨true,1176623209402⟩,⟨true,1174319538038⟩⟩,
        ⟨⟨false,111821123945⟩,⟨false,112133278038⟩⟩,
        ⟨⟨true,10972099444⟩,⟨true,10932369096⟩⟩, ⟨⟨false,1101983767⟩,⟨false,1106889971⟩⟩,
        ⟨⟨true,113165981⟩,⟨true,112570018⟩⟩, ⟨⟨false,11685325⟩,⟨false,11757432⟩⟩,
        ⟨⟨true,1231837⟩,⟨true,1222652⟩⟩, ⟨⟨false,129010⟩,⟨false,130712⟩⟩,
        ⟨⟨true,14202⟩,⟨true,13370⟩⟩, ⟨⟨false,1200⟩,⟨false,1945⟩⟩, ⟨⟨true,514⟩,⟨false,216⟩⟩,
        ⟨⟨true,236⟩,⟨false,490⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13687943933939⟩,⟨false,13701267768242⟩⟩, [
        ⟨⟨false,13632068093902⟩,⟨false,13645414030886⟩⟩,
        ⟨⟨true,1170904265887⟩,⟨true,1168602865617⟩⟩,
        ⟨⟨false,111298712802⟩,⟨false,111610183486⟩⟩,
        ⟨⟨true,10912690664⟩,⟨true,10873075657⟩⟩, ⟨⟨false,1096484795⟩,⟨false,1101374389⟩⟩,
        ⟨⟨true,112515899⟩,⟨true,111922127⟩⟩, ⟨⟨false,11624810⟩,⟨false,11696684⟩⟩,
        ⟨⟨true,1224505⟩,⟨true,1215312⟩⟩, ⟨⟨false,128301⟩,⟨false,130050⟩⟩,
        ⟨⟨true,14137⟩,⟨true,13254⟩⟩, ⟨⟨false,1177⟩,⟨false,1964⟩⟩, ⟨⟨true,529⟩,⟨false,248⟩⟩], [
        ⟨⟨false,13687943933939⟩,⟨false,13701267768242⟩⟩,
        ⟨⟨true,1176366149221⟩,⟨true,1174061955576⟩⟩,
        ⟨⟨false,111849256811⟩,⟨false,112161487439⟩⟩,
        ⟨⟨true,10969015803⟩,⟨true,10929274805⟩⟩, ⟨⟨false,1102322279⟩,⟨false,1107229935⟩⟩,
        ⟨⟨true,113128781⟩,⟨true,112532590⟩⟩, ⟨⟨false,11689400⟩,⟨false,11761580⟩⟩,
        ⟨⟨true,1231409⟩,⟨true,1222172⟩⟩, ⟨⟨false,129035⟩,⟨false,130785⟩⟩,
        ⟨⟨true,14218⟩,⟨true,13338⟩⟩, ⟨⟨false,1184⟩,⟨false,1977⟩⟩, ⟨⟨true,530⟩,⟨false,248⟩⟩,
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
        (hz : (⟨⟨false,628292358729⟩,⟨false,638109426834⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,628292358729⟩,⟨false,638109426834⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z88B0
