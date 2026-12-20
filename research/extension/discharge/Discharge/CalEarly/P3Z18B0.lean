import Discharge.CalEarly.P3Z18D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z18B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z18D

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

private def midA : Iv := ⟨⟨false,22407897446019⟩,⟨false,22409936733432⟩⟩
private def halfA : Iv := ⟨⟨false,4006522349356⟩,⟨false,4006585717662⟩⟩
private def midB : Iv := ⟨⟨false,30593237511895⟩,⟨false,30594288839755⟩⟩
private def halfB : Iv := ⟨⟨false,4177766388661⟩,⟨false,4178817716521⟩⟩
private def midDiff : Iv := ⟨⟨true,8185340065879⟩,⟨true,8184352106321⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4133564168867⟩,⟨true,4133511899345⟩⟩,
    ⟨⟨false,131923196144⟩,⟨false,131924124635⟩⟩, ⟨⟨false,1167407089⟩,⟨false,1167498003⟩⟩,
    ⟨⟨true,13628933⟩,⟨true,13628800⟩⟩, ⟨⟨true,1036084⟩,⟨true,1035992⟩⟩,
    ⟨⟨false,10993⟩,⟨false,10997⟩⟩, ⟨⟨false,1335⟩,⟨false,1339⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4133508960908⟩,⟨false,4133567143243⟩⟩,
    ⟨⟨false,132970711129⟩,⟨false,133006737656⟩⟩, ⟨⟨false,1477284396⟩,⟨false,1477957210⟩⟩,
    ⟨⟨true,12833969⟩,⟨true,12821112⟩⟩, ⟨⟨true,1347777⟩,⟨true,1346486⟩⟩,
    ⟨⟨false,6092⟩,⟨false,6117⟩⟩, ⟨⟨false,2107⟩,⟨false,2115⟩⟩, ⟨⟨false,22⟩,⟨false,27⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1769078726431⟩,⟨false,1769657765314⟩⟩, [
        ⟨⟨false,1757994612473⟩,⟨false,1758578876645⟩⟩,
        ⟨⟨true,197035636374⟩,⟨true,196879862748⟩⟩,
        ⟨⟨false,22079162947⟩,⟨false,22106988917⟩⟩, ⟨⟨true,2483770213⟩,⟨true,2479456794⟩⟩,
        ⟨⟨false,278815728⟩,⟨false,279437357⟩⟩, ⟨⟨true,31480546⟩,⟨true,31394810⟩⟩,
        ⟨⟨false,3539721⟩,⟨false,3551233⟩⟩, ⟨⟨true,401143⟩,⟨true,399605⟩⟩,
        ⟨⟨false,45157⟩,⟨false,45383⟩⟩, ⟨⟨true,5160⟩,⟨true,5091⟩⟩,
        ⟨⟨false,556⟩,⟨false,605⟩⟩, ⟨⟨true,90⟩,⟨true,41⟩⟩], [
        ⟨⟨false,1769078726431⟩,⟨false,1769657765314⟩⟩,
        ⟨⟨true,198280385953⟩,⟨true,198124602009⟩⟩,
        ⟨⟨false,22219135413⟩,⟨false,22247031113⟩⟩, ⟨⟨true,2499547064⟩,⟨true,2495217905⟩⟩,
        ⟨⟨false,280592795⟩,⟨false,281217107⟩⟩, ⟨⟨true,31681576⟩,⟨true,31595440⟩⟩,
        ⟨⟨false,3562403⟩,⟨false,3573966⟩⟩, ⟨⟨true,403716⟩,⟨true,402172⟩⟩,
        ⟨⟨false,45449⟩,⟨false,45674⟩⟩, ⟨⟨true,5194⟩,⟨true,5123⟩⟩,
        ⟨⟨false,557⟩,⟨false,613⟩⟩, ⟨⟨true,91⟩,⟨true,41⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3062710936228⟩,⟨false,3063664315982⟩⟩, [
        ⟨⟨false,3045477925233⟩,⟨false,3046440353529⟩⟩,
        ⟨⟨true,322640487618⟩,⟨true,322381749780⟩⟩,
        ⟨⟨false,34335334147⟩,⟨false,34379834200⟩⟩, ⟨⟨true,3685142231⟩,⟨true,3678533773⟩⟩,
        ⟨⟨false,396337175⟩,⟨false,397250415⟩⟩, ⟨⟨true,43054511⟩,⟨true,42933413⟩⟩,
        ⟨⟨false,4674571⟩,⟨false,4690265⟩⟩, ⟨⟨true,513446⟩,⟨true,511397⟩⟩,
        ⟨⟨false,56170⟩,⟨false,56492⟩⟩, ⟨⟨true,6279⟩,⟨true,6158⟩⟩,
        ⟨⟨false,639⟩,⟨false,738⟩⟩, ⟨⟨true,126⟩,⟨true,28⟩⟩], [
        ⟨⟨false,3062710936228⟩,⟨false,3063664315982⟩⟩,
        ⟨⟨true,324486775817⟩,⟨true,324228068212⟩⟩,
        ⟨⟨false,34534267805⟩,⟨false,34578867078⟩⟩, ⟨⟨true,3706714379⟩,⟨true,3700083918⟩⟩,
        ⟨⟨false,398683615⟩,⟨false,399600498⟩⟩, ⟨⟨true,43311768⟩,⟨true,43190139⟩⟩,
        ⟨⟨false,4702789⟩,⟨false,4718549⟩⟩, ⟨⟨true,516567⟩,⟨true,514512⟩⟩,
        ⟨⟨false,56518⟩,⟨false,56839⟩⟩, ⟨⟨true,6319⟩,⟨true,6194⟩⟩,
        ⟨⟨false,641⟩,⟨false,748⟩⟩, ⟨⟨true,127⟩,⟨true,28⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4000861964445⟩,⟨false,4002051270040⟩⟩, [
        ⟨⟨false,3980399066692⟩,⟨false,3981600041715⟩⟩,
        ⟨⟨true,400209838407⟩,⟨true,399883353887⟩⟩,
        ⟨⟨false,40776385358⟩,⟨false,40830619469⟩⟩, ⟨⟨true,4222963696⟩,⟨true,4215192445⟩⟩,
        ⟨⟨false,441161807⟩,⟨false,442202407⟩⟩, ⟨⟨true,46820906⟩,⟨true,46686513⟩⟩,
        ⟨⟨false,4989548⟩,⟨false,5006611⟩⟩, ⟨⟨true,540090⟩,⟨true,537878⟩⟩,
        ⟨⟨false,58379⟩,⟨false,58761⟩⟩, ⟨⟨true,6492⟩,⟨true,6321⟩⟩,
        ⟨⟨false,630⟩,⟨false,778⟩⟩, ⟨⟨true,158⟩,⟨true,12⟩⟩], [
        ⟨⟨false,4000861964445⟩,⟨false,4002051270040⟩⟩,
        ⟨⟨true,402325196307⟩,⟨true,401998783478⟩⟩,
        ⟨⟨false,40997796803⟩,⟨false,41052141847⟩⟩, ⟨⟨true,4246420186⟩,⟨true,4238624639⟩⟩,
        ⟨⟨false,443666206⟩,⟨false,444710753⟩⟩, ⟨⟨true,47091487⟩,⟨true,46956527⟩⟩,
        ⟨⟨false,5018885⟩,⟨false,5036018⟩⟩, ⟨⟨true,543308⟩,⟨true,541090⟩⟩,
        ⟨⟨false,58737⟩,⟨false,59117⟩⟩, ⟨⟨true,6534⟩,⟨true,6358⟩⟩,
        ⟨⟨false,632⟩,⟨false,788⟩⟩, ⟨⟨true,159⟩,⟨true,12⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4675596554694⟩,⟨false,4676930006475⟩⟩, [
        ⟨⟨false,4653556007329⟩,⟨false,4654902810160⟩⟩,
        ⟨⟨true,446194143662⟩,⟨true,445823158023⟩⟩,
        ⟨⟨false,43923511848⟩,⟨false,43983243081⟩⟩, ⟨⟨true,4439917433⟩,⟨true,4431594128⟩⟩,
        ⟨⟨false,456096311⟩,⟨false,457187447⟩⟩, ⟨⟨true,47859649⟩,⟨true,47720834⟩⟩,
        ⟨⟨false,5061414⟩,⟨false,5078879⟩⟩, ⟨⟨true,545153⟩,⟨true,542868⟩⟩,
        ⟨⟨false,58706⟩,⟨false,59137⟩⟩, ⟨⟨true,6541⟩,⟨true,6321⟩⟩,
        ⟨⟨false,614⟩,⟨false,810⟩⟩, ⟨⟨true,190⟩,⟨false,4⟩⟩], [
        ⟨⟨false,4675596554694⟩,⟨false,4676930006475⟩⟩,
        ⟨⟨true,448417956072⟩,⟨true,448047070025⟩⟩,
        ⟨⟨false,44152410028⟩,⟨false,44212256514⟩⟩, ⟨⟨true,4463893191⟩,⟨true,4455544843⟩⟩,
        ⟨⟨false,458636748⟩,⟨false,459731910⟩⟩, ⟨⟨true,48132749⟩,⟨true,47993362⟩⟩,
        ⟨⟨false,5090926⟩,⟨false,5108461⟩⟩, ⟨⟨true,548384⟩,⟨true,546094⟩⟩,
        ⟨⟨false,59064⟩,⟨false,59493⟩⟩, ⟨⟨true,6583⟩,⟨true,6358⟩⟩,
        ⟨⟨false,616⟩,⟨false,820⟩⟩, ⟨⟨true,191⟩,⟨false,4⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5156869521010⟩,⟨false,5158287597366⟩⟩, [
        ⟨⟨false,5134134493591⟩,⟨false,5135566917500⟩⟩,
        ⟨⟨true,471946620394⟩,⟨true,471546380847⟩⟩,
        ⟨⟨false,45308970036⟩,⟨false,45371661060⟩⟩, ⟨⟨true,4515230361⟩,⟨true,4506668622⟩⟩,
        ⟨⟨false,460188248⟩,⟨false,461296832⟩⟩, ⟨⟨true,48085156⟩,⟨true,47945108⟩⟩,
        ⟨⟨false,5073757⟩,⟨false,5091336⟩⟩, ⟨⟨true,545866⟩,⟨true,543530⟩⟩,
        ⟨⟨false,58720⟩,⟨false,59199⟩⟩, ⟨⟨true,6573⟩,⟨true,6305⟩⟩,
        ⟨⟨false,598⟩,⟨false,842⟩⟩, ⟨⟨true,222⟩,⟨false,20⟩⟩], [
        ⟨⟨false,5156869521010⟩,⟨false,5158287597366⟩⟩,
        ⟨⟨true,474208050521⟩,⟨true,473807925027⟩⟩,
        ⟨⟨false,45539919373⟩,⟨false,45602727092⟩⟩, ⟨⟨true,4539318751⟩,⟨true,4530731768⟩⟩,
        ⟨⟨false,462734884⟩,⟨false,463847506⟩⟩, ⟨⟨true,48358600⟩,⟨true,48217975⟩⟩,
        ⟨⟨false,5103290⟩,⟨false,5120936⟩⟩, ⟨⟨true,549098⟩,⟨true,546756⟩⟩,
        ⟨⟨false,59078⟩,⟨false,59555⟩⟩, ⟨⟨true,6615⟩,⟨true,6342⟩⟩,
        ⟨⟨false,600⟩,⟨false,852⟩⟩, ⟨⟨true,223⟩,⟨false,20⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5497315521313⟩,⟨false,5498780607331⟩⟩, [
        ⟨⟨false,5474321442122⟩,⟨false,5475801404126⟩⟩,
        ⟨⟨true,485143919595⟩,⟨true,484724372078⟩⟩,
        ⟨⟨false,45825600887⟩,⟨false,45889768709⟩⟩, ⟨⟨true,4535804921⟩,⟨true,4527154662⟩⟩,
        ⟨⟨false,461009307⟩,⟨false,462122727⟩⟩, ⟨⟨true,48118658⟩,⟨true,47978329⟩⟩,
        ⟨⟨false,5075093⟩,⟨false,5092730⟩⟩, ⟨⟨true,545945⟩,⟨true,543561⟩⟩,
        ⟨⟨false,58704⟩,⟨false,59231⟩⟩, ⟨⟨true,6605⟩,⟨true,6289⟩⟩,
        ⟨⟨false,582⟩,⟨false,874⟩⟩, ⟨⟨true,254⟩,⟨false,36⟩⟩], [
        ⟨⟨false,5497315521313⟩,⟨false,5498780607331⟩⟩,
        ⟨⟨true,487415616231⟩,⟨true,486996188360⟩⟩,
        ⟨⟨false,46056961929⟩,⟨false,46121246850⟩⟩, ⟨⟨true,4559910020⟩,⟨true,4551234470⟩⟩,
        ⟨⟨false,463556623⟩,⟨false,464674086⟩⟩, ⟨⟨true,48392129⟩,⟨true,48251223⟩⟩,
        ⟨⟨false,5104626⟩,⟨false,5122330⟩⟩, ⟨⟨true,549177⟩,⟨true,546787⟩⟩,
        ⟨⟨false,59062⟩,⟨false,59587⟩⟩, ⟨⟨true,6647⟩,⟨true,6326⟩⟩,
        ⟨⟨false,584⟩,⟨false,884⟩⟩, ⟨⟨true,255⟩,⟨false,36⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5736153441376⟩,⟨false,5737642501190⟩⟩, [
        ⟨⟨false,5713088811529⟩,⟨false,5714592977030⟩⟩,
        ⟨⟨true,490858911652⟩,⟨true,490426526135⟩⟩,
        ⟨⟨false,45966131159⟩,⟨false,46030935220⟩⟩, ⟨⟨true,4539391251⟩,⟨true,4530716289⟩⟩,
        ⟨⟨false,461101769⟩,⟨false,462216096⟩⟩, ⟨⟨true,48121158⟩,⟨true,47980760⟩⟩,
        ⟨⟨false,5075135⟩,⟨false,5092821⟩⟩, ⟨⟨true,545977⟩,⟨true,543545⟩⟩,
        ⟨⟨false,58688⟩,⟨false,59263⟩⟩, ⟨⟨true,6637⟩,⟨true,6273⟩⟩,
        ⟨⟨false,566⟩,⟨false,906⟩⟩, ⟨⟨true,286⟩,⟨false,52⟩⟩], [
        ⟨⟨false,5736153441376⟩,⟨false,5737642501190⟩⟩,
        ⟨⟨true,493132394951⟩,⟨true,492700130332⟩⟩,
        ⟨⟨false,46197538623⟩,⟨false,46262459870⟩⟩, ⟨⟨true,4563497586⟩,⟨true,4554797325⟩⟩,
        ⟨⟨false,463649115⟩,⟨false,464767489⟩⟩, ⟨⟨true,48394631⟩,⟨true,48253656⟩⟩,
        ⟨⟨false,5104668⟩,⟨false,5122421⟩⟩, ⟨⟨true,549209⟩,⟨true,546771⟩⟩,
        ⟨⟨false,59046⟩,⟨false,59619⟩⟩, ⟨⟨true,6679⟩,⟨true,6310⟩⟩,
        ⟨⟨false,568⟩,⟨false,916⟩⟩, ⟨⟨true,287⟩,⟨false,52⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,5902324963951⟩,⟨false,5903824445691⟩⟩, [
        ⟨⟨false,5879252066320⟩,⟨false,5880766707656⟩⟩,
        ⟨⟨true,492356098767⟩,⟨true,491915087620⟩⟩,
        ⟨⟨false,45982522453⟩,⟨false,46047505998⟩⟩, ⟨⟨true,4539594404⟩,⟨true,4530916147⟩⟩,
        ⟨⟨false,461104334⟩,⟨false,462218756⟩⟩, ⟨⟨true,48121221⟩,⟨true,47980774⟩⟩,
        ⟨⟨false,5075119⟩,⟨false,5092853⟩⟩, ⟨⟨true,546009⟩,⟨true,543529⟩⟩,
        ⟨⟨false,58672⟩,⟨false,59295⟩⟩, ⟨⟨true,6669⟩,⟨true,6257⟩⟩,
        ⟨⟨false,550⟩,⟨false,938⟩⟩, ⟨⟨true,318⟩,⟨false,68⟩⟩], [
        ⟨⟨false,5902324963951⟩,⟨false,5903824445691⟩⟩,
        ⟨⟨true,494629682827⟩,⟨true,494188792564⟩⟩,
        ⟨⟨false,46213931219⟩,⟨false,46279031959⟩⟩, ⟨⟨true,4563700754⟩,⟨true,4554997199⟩⟩,
        ⟨⟨false,463651680⟩,⟨false,464770149⟩⟩, ⟨⟨true,48394694⟩,⟨true,48253670⟩⟩,
        ⟨⟨false,5104652⟩,⟨false,5122453⟩⟩, ⟨⟨true,549241⟩,⟨true,546755⟩⟩,
        ⟨⟨false,59030⟩,⟨false,59651⟩⟩, ⟨⟨true,6711⟩,⟨true,6294⟩⟩,
        ⟨⟨false,552⟩,⟨false,948⟩⟩, ⟨⟨true,319⟩,⟨false,68⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6016981839820⟩,⟨false,6018488470642⟩⟩, [
        ⟨⟨false,5993905792512⟩,⟨false,5995427610572⟩⟩,
        ⟨⟨true,491670418642⟩,⟨true,491223525951⟩⟩,
        ⟨⟨false,45988754196⟩,⟨false,46053817375⟩⟩, ⟨⟨true,4539530473⟩,⟨true,4530850999⟩⟩,
        ⟨⟨false,461105021⟩,⟨false,462219501⟩⟩, ⟨⟨true,48121234⟩,⟨true,47980739⟩⟩,
        ⟨⟨false,5075103⟩,⟨false,5092885⟩⟩, ⟨⟨true,546026⟩,⟨true,543498⟩⟩,
        ⟨⟨false,58656⟩,⟨false,59327⟩⟩, ⟨⟨true,6686⟩,⟨true,6226⟩⟩,
        ⟨⟨false,534⟩,⟨false,970⟩⟩, ⟨⟨true,335⟩,⟨false,99⟩⟩], [
        ⟨⟨false,6016981839820⟩,⟨false,6018488470642⟩⟩,
        ⟨⟨true,493943970294⟩,⟨true,493497198761⟩⟩,
        ⟨⟨false,46220163317⟩,⟨false,46285343695⟩⟩, ⟨⟨true,4563636818⟩,⟨true,4554932048⟩⟩,
        ⟨⟨false,463652367⟩,⟨false,464770894⟩⟩, ⟨⟨true,48394707⟩,⟨true,48253635⟩⟩,
        ⟨⟨false,5104636⟩,⟨false,5122485⟩⟩, ⟨⟨true,549258⟩,⟨true,546724⟩⟩,
        ⟨⟨false,59014⟩,⟨false,59683⟩⟩, ⟨⟨true,6728⟩,⟨true,6263⟩⟩,
        ⟨⟨false,536⟩,⟨false,980⟩⟩, ⟨⟨true,336⟩,⟨false,99⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6095439020248⟩,⟨false,6096953836899⟩⟩, [
        ⟨⟨false,6072344795627⟩,⟨false,6073874877282⟩⟩,
        ⟨⟨true,490020277024⟩,⟨true,489569308588⟩⟩,
        ⟨⟨false,46024944813⟩,⟨false,46090170730⟩⟩, ⟨⟨true,4538706421⟩,⟨true,4530021247⟩⟩,
        ⟨⟨false,461124401⟩,⟨false,462239087⟩⟩, ⟨⟨true,48120789⟩,⟨true,47980241⟩⟩,
        ⟨⟨false,5075093⟩,⟨false,5092923⟩⟩, ⟨⟨true,546042⟩,⟨true,543466⟩⟩,
        ⟨⟨false,58640⟩,⟨false,59359⟩⟩, ⟨⟨true,6702⟩,⟨true,6194⟩⟩,
        ⟨⟨false,518⟩,⟨false,1002⟩⟩, ⟨⟨true,351⟩,⟨false,131⟩⟩], [
        ⟨⟨false,6095439020248⟩,⟨false,6096953836899⟩⟩,
        ⟨⟨true,492293414653⟩,⟨true,491842568407⟩⟩,
        ⟨⟨false,46256363680⟩,⟨false,46321706791⟩⟩, ⟨⟨true,4562812529⟩,⟨true,4554102060⟩⟩,
        ⟨⟨false,463671752⟩,⟨false,464790485⟩⟩, ⟨⟨true,48394262⟩,⟨true,48253137⟩⟩,
        ⟨⟨false,5104626⟩,⟨false,5122523⟩⟩, ⟨⟨true,549274⟩,⟨true,546692⟩⟩,
        ⟨⟨false,58998⟩,⟨false,59715⟩⟩, ⟨⟨true,6744⟩,⟨true,6231⟩⟩,
        ⟨⟨false,520⟩,⟨false,1012⟩⟩, ⟨⟨true,352⟩,⟨false,131⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6148682141137⟩,⟨false,6150204764745⟩⟩, [
        ⟨⟨false,6125552520368⟩,⟨false,6127090499647⟩⟩,
        ⟨⟨true,488096299483⟩,⟨true,487642468934⟩⟩,
        ⟨⟨false,46095523711⟩,⟨false,46160945463⟩⟩, ⟨⟨true,4536080853⟩,⟨true,4527384988⟩⟩,
        ⟨⟨false,461223364⟩,⟨false,462338637⟩⟩, ⟨⟨true,48117030⟩,⟨true,47976413⟩⟩,
        ⟨⟨false,5075214⟩,⟨false,5093093⟩⟩, ⟨⟨true,546058⟩,⟨true,543434⟩⟩,
        ⟨⟨false,58624⟩,⟨false,59391⟩⟩, ⟨⟨true,6718⟩,⟨true,6162⟩⟩,
        ⟨⟨false,502⟩,⟨false,1034⟩⟩, ⟨⟨true,367⟩,⟨false,163⟩⟩], [
        ⟨⟨false,6148682141137⟩,⟨false,6150204764745⟩⟩,
        ⟨⟨true,490368120350⟩,⟨true,489914413658⟩⟩,
        ⟨⟨false,46326992228⟩,⟨false,46392531164⟩⟩, ⟨⟨true,4560185066⟩,⟨true,4551463903⟩⟩,
        ⟨⟨false,463770786⟩,⟨false,464890110⟩⟩, ⟨⟨true,48390502⟩,⟨true,48249306⟩⟩,
        ⟨⟨false,5104747⟩,⟨false,5122694⟩⟩, ⟨⟨true,549290⟩,⟨true,546660⟩⟩,
        ⟨⟨false,58982⟩,⟨false,59747⟩⟩, ⟨⟨true,6760⟩,⟨true,6199⟩⟩,
        ⟨⟨false,504⟩,⟨false,1044⟩⟩, ⟨⟨true,368⟩,⟨false,163⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6184515913126⟩,⟨false,6186045317649⟩⟩, [
        ⟨⟨false,6161338652711⟩,⟨false,6162883496829⟩⟩,
        ⟨⟨true,486258780923⟩,⟨true,485802917453⟩⟩,
        ⟨⟨false,46190556507⟩,⟨false,46256173285⟩⟩, ⟨⟨true,4531130585⟩,⟨true,4522420151⟩⟩,
        ⟨⟨false,461483017⟩,⟨false,462599329⟩⟩, ⟨⟨true,48103338⟩,⟨true,47962609⟩⟩,
        ⟨⟨false,5075920⟩,⟨false,5093849⟩⟩, ⟨⟨true,546043⟩,⟨true,543371⟩⟩,
        ⟨⟨false,58608⟩,⟨false,59423⟩⟩, ⟨⟨true,6734⟩,⟨true,6130⟩⟩,
        ⟨⟨false,486⟩,⟨false,1066⟩⟩, ⟨⟨true,383⟩,⟨false,195⟩⟩], [
        ⟨⟨false,6184515913126⟩,⟨false,6186045317649⟩⟩,
        ⟨⟨true,488528120340⟩,⟨true,488072382644⟩⟩,
        ⟨⟨false,46422155199⟩,⟨false,46487889168⟩⟩, ⟨⟨true,4555227921⟩,⟨true,4546492184⟩⟩,
        ⟨⟨false,464030807⟩,⟨false,465151167⟩⟩, ⟨⟨true,48376789⟩,⟨true,48235483⟩⟩,
        ⟨⟨false,5105454⟩,⟨false,5123452⟩⟩, ⟨⟨true,549275⟩,⟨true,546597⟩⟩,
        ⟨⟨false,58966⟩,⟨false,59779⟩⟩, ⟨⟨true,6776⟩,⟨true,6167⟩⟩,
        ⟨⟨false,488⟩,⟨false,1076⟩⟩, ⟨⟨true,384⟩,⟨false,195⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6208433632238⟩,⟨false,6209968589201⟩⟩, [
        ⟨⟨false,6185203080603⟩,⟨false,6186753545961⟩⟩,
        ⟨⟨true,484669433880⟩,⟨true,484212114026⟩⟩,
        ⟨⟨false,46296861096⟩,⟨false,46362654563⟩⟩, ⟨⟨true,4523989476⟩,⟨true,4515262089⟩⟩,
        ⟨⟨false,461964773⟩,⟨false,463082595⟩⟩, ⟨⟨true,48070723⟩,⟨true,47929824⟩⟩,
        ⟨⟨false,5078116⟩,⟨false,5096102⟩⟩, ⟨⟨true,545916⟩,⟨true,543195⟩⟩,
        ⟨⟨false,58594⟩,⟨false,59457⟩⟩, ⟨⟨true,6750⟩,⟨true,6098⟩⟩,
        ⟨⟨false,470⟩,⟨false,1098⟩⟩, ⟨⟨true,399⟩,⟨false,227⟩⟩], [
        ⟨⟨false,6208433632238⟩,⟨false,6209968589201⟩⟩,
        ⟨⟨true,486935193503⟩,⟨true,486478001247⟩⟩,
        ⟨⟨false,46528701299⟩,⟨false,46594611999⟩⟩, ⟨⟨true,4548070451⟩,⟨true,4539317743⟩⟩,
        ⟨⟨false,464513673⟩,⟨false,465635546⟩⟩, ⟨⟨true,48344097⟩,⟨true,48202621⟩⟩,
        ⟨⟨false,5107656⟩,⟨false,5125710⟩⟩, ⟨⟨true,549147⟩,⟨true,546420⟩⟩,
        ⟨⟨false,58952⟩,⟨false,59813⟩⟩, ⟨⟨true,6792⟩,⟨true,6135⟩⟩,
        ⟨⟨false,472⟩,⟨false,1108⟩⟩, ⟨⟨true,400⟩,⟨false,227⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6224265975933⟩,⟨false,6225805292703⟩⟩, [
        ⟨⟨false,6200982180621⟩,⟨false,6202537057628⟩⟩,
        ⟨⟨true,483376904238⟩,⟨true,482918526359⟩⟩,
        ⟨⟨false,46403039749⟩,⟨false,46468984701⟩⟩, ⟨⟨true,4515241867⟩,⟨true,4506496800⟩⟩,
        ⟨⟨false,462687517⟩,⟨false,463807242⟩⟩, ⟨⟨true,48010859⟩,⟨true,47869726⟩⟩,
        ⟨⟨false,5083069⟩,⟨false,5101119⟩⟩, ⟨⟨true,545524⟩,⟨true,542754⟩⟩,
        ⟨⟨false,58605⟩,⟨false,59516⟩⟩, ⟨⟨true,6766⟩,⟨true,6066⟩⟩,
        ⟨⟨false,454⟩,⟨false,1130⟩⟩, ⟨⟨true,415⟩,⟨false,259⟩⟩], [
        ⟨⟨false,6224265975933⟩,⟨false,6225805292703⟩⟩,
        ⟨⟨true,485638277296⟩,⟨true,485180028686⟩⟩,
        ⟨⟨false,46635242378⟩,⟨false,46701304652⟩⟩, ⟨⟨true,4539292811⟩,⟨true,4530522398⟩⟩,
        ⟨⟨false,465238915⟩,⟨false,466362689⟩⟩, ⟨⟨true,48284026⟩,⟨true,48142314⟩⟩,
        ⟨⟨false,5112625⟩,⟨false,5130746⟩⟩, ⟨⟨true,548754⟩,⟨true,545979⟩⟩,
        ⟨⟨false,58963⟩,⟨false,59872⟩⟩, ⟨⟨true,6808⟩,⟨true,6103⟩⟩,
        ⟨⟨false,456⟩,⟨false,1140⟩⟩, ⟨⟨true,416⟩,⟨false,259⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6234659644617⟩,⟨false,6236202276037⟩⟩, [
        ⟨⟨false,6211326624173⟩,⟨false,6212884852278⟩⟩,
        ⟨⟨true,482370481600⟩,⟨true,481911320989⟩⟩,
        ⟨⟨false,46501155736⟩,⟨false,46567225926⟩⟩, ⟨⟨true,4505656841⟩,⟨true,4496894658⟩⟩,
        ⟨⟨false,463625818⟩,⟨false,464747695⟩⟩, ⟨⟨true,47918837⟩,⟨true,47777405⟩⟩,
        ⟨⟨false,5092092⟩,⟨false,5110219⟩⟩, ⟨⟨true,544655⟩,⟨true,541835⟩⟩,
        ⟨⟨false,58668⟩,⟨false,59628⟩⟩, ⟨⟨true,6782⟩,⟨true,6034⟩⟩,
        ⟨⟨false,438⟩,⟨false,1162⟩⟩, ⟨⟨true,431⟩,⟨false,291⟩⟩], [
        ⟨⟨false,6234659644617⟩,⟨false,6236202276037⟩⟩,
        ⟨⟨true,484627045714⟩,⟨true,484168015598⟩⟩,
        ⟨⟨false,46733829123⟩,⟨false,46800016765⟩⟩, ⟨⟨true,4529661605⟩,⟨true,4520874042⟩⟩,
        ⟨⟨false,466181756⟩,⟨false,467307687⟩⟩, ⟨⟨true,48191561⟩,⟨true,48049548⟩⟩,
        ⟨⟨false,5121694⟩,⟨false,5139893⟩⟩, ⟨⟨true,547883⟩,⟨true,545056⟩⟩,
        ⟨⟨false,59027⟩,⟨false,59985⟩⟩, ⟨⟨true,6824⟩,⟨true,6071⟩⟩,
        ⟨⟨false,440⟩,⟨false,1172⟩⟩, ⟨⟨true,432⟩,⟨false,291⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6241426559900⟩,⟨false,6242971646075⟩⟩, [
        ⟨⟨false,6218050574969⟩,⟨false,6219611281789⟩⟩,
        ⟨⟨true,481612490259⟩,⟨true,481152753053⟩⟩,
        ⟨⟨false,46586735531⟩,⟨false,46652906463⟩⟩, ⟨⟨true,4495979742⟩,⟨true,4487201844⟩⟩,
        ⟨⟨false,464721760⟩,⟨false,465845930⟩⟩, ⟨⟨true,47794546⟩,⟨true,47652761⟩⟩,
        ⟨⟨false,5106190⟩,⟨false,5124406⟩⟩, ⟨⟨true,543072⟩,⟨true,540197⟩⟩,
        ⟨⟨false,58829⟩,⟨false,59837⟩⟩, ⟨⟨true,6785⟩,⟨true,5989⟩⟩,
        ⟨⟨false,422⟩,⟨false,1194⟩⟩, ⟨⟨true,447⟩,⟨false,323⟩⟩], [
        ⟨⟨false,6241426559900⟩,⟨false,6242971646075⟩⟩,
        ⟨⟨true,483864195956⟩,⟨true,483404589940⟩⟩,
        ⟨⟨false,46819959146⟩,⟨false,46886247705⟩⟩, ⟨⟨true,4519922091⟩,⟨true,4511118771⟩⟩,
        ⟨⟨false,467284788⟩,⟨false,468413021⟩⟩, ⟨⟨true,48066462⟩,⟨true,47924097⟩⟩,
        ⟨⟨false,5135885⟩,⟨false,5154174⟩⟩, ⟨⟨true,546290⟩,⟨true,543410⟩⟩,
        ⟨⟨false,59188⟩,⟨false,60195⟩⟩, ⟨⟨true,6827⟩,⟨true,6026⟩⟩,
        ⟨⟨false,424⟩,⟨false,1204⟩⟩, ⟨⟨true,448⟩,⟨false,323⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5666582495800⟩,⟨false,5673426898697⟩⟩, [
        ⟨⟨false,5630483738725⟩,⟨false,5637335084716⟩⟩,
        ⟨⟨true,636927107266⟩,⟨true,635652656085⟩⟩,
        ⟨⟨false,71858399214⟩,⟨false,72059862354⟩⟩, ⟨⟨true,8163551198⟩,⟨true,8134162850⟩⟩,
        ⟨⟨false,921974975⟩,⟨false,926062187⟩⟩, ⟨⟨true,105188708⟩,⟨true,104637848⟩⟩,
        ⟨⟨false,11890854⟩,⟨false,11963502⟩⟩, ⟨⟨true,1362396⟩,⟨true,1352944⟩⟩,
        ⟨⟨false,154112⟩,⟨false,155360⟩⟩, ⟨⟨true,17754⟩,⟨true,17561⟩⟩,
        ⟨⟨false,1980⟩,⟨false,2052⟩⟩, ⟨⟨true,260⟩,⟨true,203⟩⟩], [
        ⟨⟨false,5666582495800⟩,⟨false,5673426898697⟩⟩,
        ⟨⟨true,641015929624⟩,⟨true,639738964137⟩⟩,
        ⟨⟨false,72321569750⟩,⟨false,72523696819⟩⟩, ⟨⟨true,8216237244⟩,⟨true,8186729971⟩⟩,
        ⟨⟨false,927948665⟩,⟨false,932054409⟩⟩, ⟨⟨true,105871095⟩,⟨true,105317547⟩⟩,
        ⟨⟨false,11968293⟩,⟨false,12041306⟩⟩, ⟨⟨true,1371278⟩,⟨true,1361773⟩⟩,
        ⟨⟨false,155126⟩,⟨false,156372⟩⟩, ⟨⟨true,17867⟩,⟨true,17674⟩⟩,
        ⟨⟨false,1997⟩,⟨false,2067⟩⟩, ⟨⟨true,260⟩,⟨true,205⟩⟩, ⟨⟨false,0⟩,⟨false,53⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,9225641099200⟩,⟨false,9236255887262⟩⟩, [
        ⟨⟨false,9172298810069⟩,⟨false,9182928388930⟩⟩,
        ⟨⟨true,986071263633⟩,⟨true,984125055519⟩⟩,
        ⟨⟨false,106205326211⟩,⟨false,106503042092⟩⟩,
        ⟨⟨true,11567434823⟩,⟨true,11525529372⟩⟩, ⟨⟨false,1257417239⟩,⟨false,1263045293⟩⟩,
        ⟨⟨true,138607541⟩,⟨true,137873515⟩⟩, ⟨⟨false,15189373⟩,⟨false,15283307⟩⟩,
        ⟨⟨true,1692744⟩,⟨true,1680836⟩⟩, ⟨⟨false,186745⟩,⟨false,188301⟩⟩,
        ⟨⟨true,21065⟩,⟨true,20794⟩⟩, ⟨⟨false,2278⟩,⟨false,2407⟩⟩, ⟨⟨true,319⟩,⟨true,209⟩⟩], [
        ⟨⟨false,9225641099200⟩,⟨false,9236255887262⟩⟩,
        ⟨⟨true,991863436464⟩,⟨true,989913978686⟩⟩,
        ⟨⟨false,106836904860⟩,⟨false,107135509069⟩⟩,
        ⟨⟨true,11636844401⟩,⟨true,11594782533⟩⟩, ⟨⟨false,1265046979⟩,⟨false,1270698825⟩⟩,
        ⟨⟨true,139455238⟩,⟨true,138717845⟩⟩, ⟨⟨false,15283205⟩,⟨false,15377585⟩⟩,
        ⟨⟨true,1703273⟩,⟨true,1691299⟩⟩, ⟨⟨false,187921⟩,⟨false,189479⟩⟩,
        ⟨⟨true,21195⟩,⟨true,20923⟩⟩, ⟨⟨false,2298⟩,⟨false,2422⟩⟩, ⟨⟨true,319⟩,⟨true,211⟩⟩,
        ⟨⟨true,16⟩,⟨false,85⟩⟩, ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,11440939171372⟩,⟨false,11453572042415⟩⟩, [
        ⟨⟨false,11379799561032⟩,⟨false,11392453152829⟩⟩,
        ⟨⟨true,1171395684492⟩,⟨true,1169102014785⟩⟩,
        ⟨⟨false,121744128689⟩,⟨false,122086258730⟩⟩,
        ⟨⟨true,12881010361⟩,⟨true,12834058252⟩⟩, ⟨⟨false,1367874655⟩,⟨false,1374041107⟩⟩,
        ⟨⟨true,148008884⟩,⟨true,147219585⟩⟩, ⟨⟨false,15981974⟩,⟨false,16081463⟩⟩,
        ⟨⟨true,1760674⟩,⟨true,1748190⟩⟩, ⟨⟨false,192460⟩,⟨false,194116⟩⟩,
        ⟨⟨true,21584⟩,⟨true,21257⟩⟩, ⟨⟨false,2293⟩,⟨false,2475⟩⟩, ⟨⟨true,351⟩,⟨true,193⟩⟩], [
        ⟨⟨false,11440939171372⟩,⟨false,11453572042415⟩⟩,
        ⟨⟨true,1177844633425⟩,⟨true,1175547558234⟩⟩,
        ⟨⟨false,122431135322⟩,⟨false,122774223154⟩⟩,
        ⟨⟨true,12955120605⟩,⟨true,12908001356⟩⟩, ⟨⟨false,1375902139⟩,⟨false,1382093711⟩⟩,
        ⟨⟨true,148890536⟩,⟨true,148097726⟩⟩, ⟨⟨false,16078685⟩,⟨false,16178633⟩⟩,
        ⟨⟨true,1771449⟩,⟨true,1758896⟩⟩, ⟨⟨false,193660⟩,⟨false,195313⟩⟩,
        ⟨⟨true,21714⟩,⟨true,21388⟩⟩, ⟨⟨false,2313⟩,⟨false,2490⟩⟩, ⟨⟨true,351⟩,⟨true,195⟩⟩,
        ⟨⟨true,32⟩,⟨false,117⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,12807447571591⟩,⟨false,12821122610231⟩⟩, [
        ⟨⟨false,12743029104291⟩,⟨false,12756728604381⟩⟩,
        ⟨⟨true,1265792122492⟩,⟨true,1263321542123⟩⟩,
        ⟨⟨false,128280279805⟩,⟨false,128642109908⟩⟩,
        ⟨⟨true,13337980600⟩,⟨true,13289127784⟩⟩, ⟨⟨false,1399670278⟩,⟨false,1406007375⟩⟩,
        ⟨⟨true,150252760⟩,⟨true,149448752⟩⟩, ⟨⟨false,16138763⟩,⟨false,16239513⟩⟩,
        ⟨⟨true,1771859⟩,⟨true,1759238⟩⟩, ⟨⟨false,193218⟩,⟨false,194930⟩⟩,
        ⟨⟨true,21665⟩,⟨true,21289⟩⟩, ⟨⟨false,2277⟩,⟨false,2507⟩⟩, ⟨⟨true,383⟩,⟨true,177⟩⟩], [
        ⟨⟨false,12807447571591⟩,⟨false,12821122610231⟩⟩,
        ⟨⟨true,1272469363405⟩,⟨true,1269995372252⟩⟩,
        ⟨⟨false,128983236890⟩,⟨false,129346044119⟩⟩,
        ⟨⟨true,13413211843⟩,⟨true,13364189184⟩⟩, ⟨⟨false,1407776429⟩,⟨false,1414138931⟩⟩,
        ⟨⟨true,151139989⟩,⟨true,150332446⟩⟩, ⟨⟨false,16235868⟩,⟨false,16337079⟩⟩,
        ⟨⟨true,1782661⟩,⟨true,1769971⟩⟩, ⟨⟨false,194421⟩,⟨false,196132⟩⟩,
        ⟨⟨true,21795⟩,⟨true,21420⟩⟩, ⟨⟨false,2297⟩,⟨false,2522⟩⟩, ⟨⟨true,383⟩,⟨true,179⟩⟩,
        ⟨⟨true,48⟩,⟨false,149⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,13642811169581⟩,⟨false,13656999455215⟩⟩, [
        ⟨⟨false,13577149264638⟩,⟨false,13591364055232⟩⟩,
        ⟨⟨true,1311214616578⟩,⟨true,1308655211817⟩⟩,
        ⟨⟨false,130759081173⟩,⟨false,131129191267⟩⟩,
        ⟨⟨true,13474964968⟩,⟨true,13425463011⟩⟩, ⟨⟨false,1407211163⟩,⟨false,1413595214⟩⟩,
        ⟨⟨true,150675366⟩,⟨true,149868087⟩⟩, ⟨⟨false,16162186⟩,⟨false,16263186⟩⟩,
        ⟨⟨true,1773213⟩,⟨true,1760533⟩⟩, ⟨⟨false,193267⟩,⟨false,195029⟩⟩,
        ⟨⟨true,21697⟩,⟨true,21273⟩⟩, ⟨⟨false,2261⟩,⟨false,2539⟩⟩, ⟨⟨true,415⟩,⟨true,161⟩⟩], [
        ⟨⟨false,13642811169581⟩,⟨false,13656999455215⟩⟩,
        ⟨⟨true,1317960232528⟩,⟨true,1315397431706⟩⟩,
        ⟨⟨false,131465821003⟩,⟨false,131836912952⟩⟩,
        ⟨⟨true,13550407150⟩,⟨true,13500734771⟩⟩, ⟨⟨false,1415329073⟩,⟨false,1421738580⟩⟩,
        ⟨⟨true,151563264⟩,⟨true,150752440⟩⟩, ⟨⟨false,16259331⟩,⟨false,16360789⟩⟩,
        ⟨⟨true,1784019⟩,⟨true,1771268⟩⟩, ⟨⟨false,194470⟩,⟨false,196231⟩⟩,
        ⟨⟨true,21827⟩,⟨true,21404⟩⟩, ⟨⟨false,2281⟩,⟨false,2554⟩⟩, ⟨⟨true,415⟩,⟨true,163⟩⟩,
        ⟨⟨true,64⟩,⟨false,181⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,14148894334238⟩,⟨false,14163318568190⟩⟩, [
        ⟨⟨false,14082831950047⟩,⟨false,14097283648485⟩⟩,
        ⟨⟨true,1331232097636⟩,⟨true,1328628421364⟩⟩,
        ⟨⟨false,131557142264⟩,⟨false,131930468511⟩⟩,
        ⟨⟨true,13507394175⟩,⟨true,13457701679⟩⟩, ⟨⟨false,1408526876⟩,⟨false,1414921294⟩⟩,
        ⟨⟨true,150730129⟩,⟨true,149922278⟩⟩, ⟨⟨false,16164415⟩,⟨false,16265487⟩⟩,
        ⟨⟨true,1773334⟩,⟨true,1760603⟩⟩, ⟨⟨false,193251⟩,⟨false,195061⟩⟩,
        ⟨⟨true,21729⟩,⟨true,21257⟩⟩, ⟨⟨false,2245⟩,⟨false,2571⟩⟩, ⟨⟨true,447⟩,⟨true,145⟩⟩], [
        ⟨⟨false,14148894334238⟩,⟨false,14163318568190⟩⟩,
        ⟨⟨true,1337993883370⟩,⟨true,1335386818926⟩⟩,
        ⟨⟨false,132264542332⟩,⟨false,132638851414⟩⟩,
        ⟨⟨true,13582863656⟩,⟨true,13533000640⟩⟩, ⟨⟨false,1416645918⟩,⟨false,1423065799⟩⟩,
        ⟨⟨true,151618074⟩,⟨true,150806679⟩⟩, ⟨⟨false,16261564⟩,⟨false,16363093⟩⟩,
        ⟨⟨true,1784140⟩,⟨true,1771338⟩⟩, ⟨⟨false,194454⟩,⟨false,196263⟩⟩,
        ⟨⟨true,21859⟩,⟨true,21388⟩⟩, ⟨⟨false,2265⟩,⟨false,2586⟩⟩, ⟨⟨true,447⟩,⟨true,147⟩⟩,
        ⟨⟨true,80⟩,⟨false,213⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,14452738803968⟩,⟨false,14467259698329⟩⟩, [
        ⟨⟨false,14386581554369⟩,⟨false,14401130273024⟩⟩,
        ⟨⟨true,1338714535926⟩,⟨true,1336088691503⟩⟩,
        ⟨⟨false,131745938973⟩,⟨false,132120348418⟩⟩,
        ⟨⟨true,13512342572⟩,⟨true,13462607752⟩⟩, ⟨⟨false,1408657298⟩,⟨false,1415053263⟩⟩,
        ⟨⟨true,150733736⟩,⟨true,149925796⟩⟩, ⟨⟨false,16164488⟩,⟨false,16265610⟩⟩,
        ⟨⟨true,1773366⟩,⟨true,1760587⟩⟩, ⟨⟨false,193235⟩,⟨false,195093⟩⟩,
        ⟨⟨true,21761⟩,⟨true,21241⟩⟩, ⟨⟨false,2229⟩,⟨false,2603⟩⟩, ⟨⟨true,479⟩,⟨true,129⟩⟩], [
        ⟨⟨false,14452738803968⟩,⟨false,14467259698329⟩⟩,
        ⟨⟨true,1345478784765⟩,⟨true,1342849554055⟩⟩,
        ⟨⟨false,132453404573⟩,⟨false,132828797006⟩⟩,
        ⟨⟨true,13587813839⟩,⟨true,13537908491⟩⟩, ⟨⟨false,1416776387⟩,⟨false,1423197816⟩⟩,
        ⟨⟨true,151621683⟩,⟨true,150810198⟩⟩, ⟨⟨false,16261637⟩,⟨false,16363216⟩⟩,
        ⟨⟨true,1784172⟩,⟨true,1771322⟩⟩, ⟨⟨false,194438⟩,⟨false,196295⟩⟩,
        ⟨⟨true,21891⟩,⟨true,21372⟩⟩, ⟨⟨false,2249⟩,⟨false,2618⟩⟩, ⟨⟨true,479⟩,⟨true,131⟩⟩,
        ⟨⟨true,96⟩,⟨false,245⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,14633524423801⟩,⟨false,14648076069806⟩⟩, [
        ⟨⟨false,14567357176336⟩,⟨false,14581936720902⟩⟩,
        ⟨⟨true,1340450264995⟩,⟨true,1337813064383⟩⟩,
        ⟨⟨false,131765737107⟩,⟨false,132140391596⟩⟩,
        ⟨⟨true,13512597244⟩,⟨true,13462857796⟩⟩, ⟨⟨false,1408660617⟩,⟨false,1415056701⟩⟩,
        ⟨⟨true,150733811⟩,⟨true,149925822⟩⟩, ⟨⟨false,16164472⟩,⟨false,16265642⟩⟩,
        ⟨⟨true,1773398⟩,⟨true,1760571⟩⟩, ⟨⟨false,193219⟩,⟨false,195125⟩⟩,
        ⟨⟨true,21793⟩,⟨true,21225⟩⟩, ⟨⟨false,2213⟩,⟨false,2635⟩⟩, ⟨⟨true,511⟩,⟨true,113⟩⟩], [
        ⟨⟨false,14633524423801⟩,⟨false,14648076069806⟩⟩,
        ⟨⟨true,1347214640004⟩,⟨true,1344574053130⟩⟩,
        ⟨⟨false,132473204389⟩,⟨false,132848841878⟩⟩,
        ⟨⟨true,13588068535⟩,⟨true,13538158558⟩⟩, ⟨⟨false,1416779706⟩,⟨false,1423201254⟩⟩,
        ⟨⟨true,151621758⟩,⟨true,150810224⟩⟩, ⟨⟨false,16261621⟩,⟨false,16363248⟩⟩,
        ⟨⟨true,1784204⟩,⟨true,1771306⟩⟩, ⟨⟨false,194422⟩,⟨false,196327⟩⟩,
        ⟨⟨true,21923⟩,⟨true,21356⟩⟩, ⟨⟨false,2233⟩,⟨false,2650⟩⟩, ⟨⟨true,511⟩,⟨true,115⟩⟩,
        ⟨⟨true,112⟩,⟨false,277⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,14740117609068⟩,⟨false,14754686386486⟩⟩, [
        ⟨⟨false,14673947708957⟩,⟨false,14688544414195⟩⟩,
        ⟨⟨true,1339863063565⟩,⟨true,1337219375930⟩⟩,
        ⟨⟨false,131770973019⟩,⟨false,132145707505⟩⟩,
        ⟨⟨true,13512544759⟩,⟨true,13462804139⟩⟩, ⟨⟨false,1408661163⟩,⟨false,1415057308⟩⟩,
        ⟨⟨true,150733824⟩,⟨true,149925787⟩⟩, ⟨⟨false,16164456⟩,⟨false,16265674⟩⟩,
        ⟨⟨true,1773415⟩,⟨true,1760540⟩⟩, ⟨⟨false,193203⟩,⟨false,195157⟩⟩,
        ⟨⟨true,21810⟩,⟨true,21194⟩⟩, ⟨⟨false,2197⟩,⟨false,2667⟩⟩, ⟨⟨true,528⟩,⟨true,82⟩⟩], [
        ⟨⟨false,14740117609068⟩,⟨false,14754686386486⟩⟩,
        ⟨⟨true,1346627411917⟩,⟨true,1343980338266⟩⟩,
        ⟨⟨false,132478440584⟩,⟨false,132854158076⟩⟩,
        ⟨⟨true,13588016048⟩,⟨true,13538104896⟩⟩, ⟨⟨false,1416780253⟩,⟨false,1423201861⟩⟩,
        ⟨⟨true,151621771⟩,⟨true,150810189⟩⟩, ⟨⟨false,16261605⟩,⟨false,16363280⟩⟩,
        ⟨⟨true,1784221⟩,⟨true,1771275⟩⟩, ⟨⟨false,194406⟩,⟨false,196359⟩⟩,
        ⟨⟨true,21940⟩,⟨true,21325⟩⟩, ⟨⟨false,2217⟩,⟨false,2682⟩⟩, ⟨⟨true,528⟩,⟨true,84⟩⟩,
        ⟨⟨true,128⟩,⟨false,309⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,14802396606750⟩,⟨false,14816985277439⟩⟩, [
        ⟨⟨false,14736212693052⟩,⟨false,14750829366625⟩⟩,
        ⟨⟨true,1338574150165⟩,⟨true,1335926230872⟩⟩,
        ⟨⟨false,131798839439⟩,⟨false,132173737995⟩⟩,
        ⟨⟨true,13511918017⟩,⟨true,13462171924⟩⟩, ⟨⟨false,1408675740⟩,⟨false,1415072088⟩⟩,
        ⟨⟨true,150733499⟩,⟨true,149925409⟩⟩, ⟨⟨false,16164443⟩,⟨false,16265709⟩⟩,
        ⟨⟨true,1773431⟩,⟨true,1760508⟩⟩, ⟨⟨false,193187⟩,⟨false,195189⟩⟩,
        ⟨⟨true,21826⟩,⟨true,21162⟩⟩, ⟨⟨false,2181⟩,⟨false,2699⟩⟩, ⟨⟨true,544⟩,⟨true,50⟩⟩], [
        ⟨⟨false,14802396606750⟩,⟨false,14816985277439⟩⟩,
        ⟨⟨true,1345338183299⟩,⟨true,1342686878866⟩⟩,
        ⟨⟨false,132506314346⟩,⟨false,132882195905⟩⟩,
        ⟨⟨true,13587389130⟩,⟨true,13537472506⟩⟩, ⟨⟨false,1416794835⟩,⟨false,1423216646⟩⟩,
        ⟨⟨true,151621446⟩,⟨true,150809811⟩⟩, ⟨⟨false,16261592⟩,⟨false,16363315⟩⟩,
        ⟨⟨true,1784237⟩,⟨true,1771243⟩⟩, ⟨⟨false,194390⟩,⟨false,196391⟩⟩,
        ⟨⟨true,21956⟩,⟨true,21293⟩⟩, ⟨⟨false,2201⟩,⟨false,2714⟩⟩, ⟨⟨true,544⟩,⟨true,52⟩⟩,
        ⟨⟨true,144⟩,⟨false,341⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,14838457451751⟩,⟨false,14853063530650⟩⟩, [
        ⟨⟨false,14772249779527⟩,⟨false,14786883936890⟩⟩,
        ⟨⟨true,1337277701654⟩,⟨true,1334626903886⟩⟩,
        ⟨⟨false,131846169920⟩,⟨false,132221257474⟩⟩,
        ⟨⟨true,13510164914⟩,⟨true,13460408893⟩⟩, ⟨⟨false,1408741562⟩,⟨false,1415138433⟩⟩,
        ⟨⟨true,150731017⟩,⟨true,149922857⟩⟩, ⟨⟨false,16164517⟩,⟨false,16265832⟩⟩,
        ⟨⟨true,1773447⟩,⟨true,1760476⟩⟩, ⟨⟨false,193171⟩,⟨false,195221⟩⟩,
        ⟨⟨true,21842⟩,⟨true,21130⟩⟩, ⟨⟨false,2165⟩,⟨false,2731⟩⟩, ⟨⟨true,560⟩,⟨true,18⟩⟩], [
        ⟨⟨false,14838457451751⟩,⟨false,14853063530650⟩⟩,
        ⟨⟨true,1344040854858⟩,⟨true,1341386673120⟩⟩,
        ⟨⟨false,132553677879⟩,⟨false,132929748439⟩⟩,
        ⟨⟨true,13585634771⟩,⟨true,13535708214⟩⟩, ⟨⟨false,1416860705⟩,⟨false,1423283039⟩⟩,
        ⟨⟨true,151618963⟩,⟨true,150807256⟩⟩, ⟨⟨false,16261666⟩,⟨false,16363438⟩⟩,
        ⟨⟨true,1784253⟩,⟨true,1771211⟩⟩, ⟨⟨false,194374⟩,⟨false,196423⟩⟩,
        ⟨⟨true,21972⟩,⟨true,21261⟩⟩, ⟨⟨false,2185⟩,⟨false,2746⟩⟩, ⟨⟨true,560⟩,⟨true,20⟩⟩,
        ⟨⟨true,160⟩,⟨false,373⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,14859149919786⟩,⟨false,14873769463083⟩⟩, [
        ⟨⟨false,14792914729601⟩,⟨false,14807562409600⟩⟩,
        ⟨⟨true,1336216905957⟩,⟨true,1333564105348⟩⟩,
        ⟨⟨false,131901020960⟩,⟨false,132276286680⟩⟩,
        ⟨⟨true,13507307874⟩,⟨true,13457538840⟩⟩, ⟨⟨false,1408891435⟩,⟨false,1415289219⟩⟩,
        ⟨⟨true,150723122⟩,⟨true,149914858⟩⟩, ⟨⟨false,16164914⟩,⟨false,16266279⟩⟩,
        ⟨⟨true,1773449⟩,⟨true,1760430⟩⟩, ⟨⟨false,193155⟩,⟨false,195253⟩⟩,
        ⟨⟨true,21858⟩,⟨true,21098⟩⟩, ⟨⟨false,2149⟩,⟨false,2763⟩⟩, ⟨⟨true,576⟩,⟨false,14⟩⟩], [
        ⟨⟨false,14859149919786⟩,⟨false,14873769463083⟩⟩,
        ⟨⟨true,1342978625876⟩,⟨true,1340322442339⟩⟩,
        ⟨⟨false,132608604114⟩,⟨false,132984852884⟩⟩,
        ⟨⟨true,13582773755⟩,⟨true,13532834181⟩⟩, ⟨⟨false,1417010793⟩,⟨false,1423434033⟩⟩,
        ⟨⟨true,151611056⟩,⟨true,150799245⟩⟩, ⟨⟨false,16262064⟩,⟨false,16363886⟩⟩,
        ⟨⟨true,1784255⟩,⟨true,1771165⟩⟩, ⟨⟨false,194358⟩,⟨false,196455⟩⟩,
        ⟨⟨true,21988⟩,⟨true,21229⟩⟩, ⟨⟨false,2169⟩,⟨false,2778⟩⟩, ⟨⟨true,576⟩,⟨false,12⟩⟩,
        ⟨⟨true,176⟩,⟨false,405⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,14870917056367⟩,⟨false,14885546287083⟩⟩, [
        ⟨⟨false,14804655492357⟩,⟨false,14819312897758⟩⟩,
        ⟨⟨true,1335432954426⟩,⟨true,1332778728133⟩⟩,
        ⟨⟨false,131953594168⟩,⟨false,132329012709⟩⟩,
        ⟨⟨true,13503766740⟩,⟨true,13453983539⟩⟩, ⟨⟨false,1409130985⟩,⟨false,1415530007⟩⟩,
        ⟨⟨true,150706869⟩,⟨true,149898459⟩⟩, ⟨⟨false,16165999⟩,⟨false,16267422⟩⟩,
        ⟨⟨true,1773397⟩,⟨true,1760330⟩⟩, ⟨⟨false,193139⟩,⟨false,195285⟩⟩,
        ⟨⟨true,21874⟩,⟨true,21066⟩⟩, ⟨⟨false,2133⟩,⟨false,2795⟩⟩, ⟨⟨true,592⟩,⟨false,46⟩⟩], [
        ⟨⟨false,14870917056367⟩,⟨false,14885546287083⟩⟩,
        ⟨⟨true,1342192897857⟩,⟨true,1339535289318⟩⟩,
        ⟨⟨false,132661297499⟩,⟨false,133037699180⟩⟩,
        ⟨⟨true,13579224455⟩,⟨true,13529270703⟩⟩, ⟨⟨false,1417250900⟩,⟨false,1423675383⟩⟩,
        ⟨⟨true,151594764⟩,⟨true,150782806⟩⟩, ⟨⟨false,16263154⟩,⟨false,16365030⟩⟩,
        ⟨⟨true,1784203⟩,⟨true,1771065⟩⟩, ⟨⟨false,194342⟩,⟨false,196487⟩⟩,
        ⟨⟨true,22004⟩,⟨true,21197⟩⟩, ⟨⟨false,2153⟩,⟨false,2810⟩⟩, ⟨⟨true,592⟩,⟨false,44⟩⟩,
        ⟨⟨true,192⟩,⟨false,437⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,14877548550681⟩,⟨false,14892184415926⟩⟩, [
        ⟨⟨false,14811264464262⟩,⟨false,14825928525379⟩⟩,
        ⟨⟨true,1334889094845⟩,⟨true,1332233858550⟩⟩,
        ⟨⟨false,131998478666⟩,⟨false,132374020817⟩⟩,
        ⟨⟨true,13500051694⟩,⟨true,13450254733⟩⟩, ⟨⟨false,1409439367⟩,⟨false,1415839838⟩⟩,
        ⟨⟨true,150681217⟩,⟨true,149872620⟩⟩, ⟨⟨false,16168119⟩,⟨false,16269603⟩⟩,
        ⟨⟨true,1773242⟩,⟨true,1760126⟩⟩, ⟨⟨false,193130⟩,⟨false,195324⟩⟩,
        ⟨⟨true,21890⟩,⟨true,21034⟩⟩, ⟨⟨false,2117⟩,⟨false,2827⟩⟩, ⟨⟨true,608⟩,⟨false,78⟩⟩], [
        ⟨⟨false,14877548550681⟩,⟨false,14892184415926⟩⟩,
        ⟨⟨true,1341647174051⟩,⟨true,1338988555604⟩⟩,
        ⟨⟨false,132706336746⟩,⟨false,133082862183⟩⟩,
        ⟨⟨true,13575496525⟩,⟨true,13525528988⟩⟩, ⟨⟨false,1417560357⟩,⟨false,1423986294⟩⟩,
        ⟨⟨true,151569021⟩,⟨true,150756877⟩⟩, ⟨⟨false,16265282⟩,⟨false,16367219⟩⟩,
        ⟨⟨true,1784048⟩,⟨true,1770860⟩⟩, ⟨⟨false,194333⟩,⟨false,196526⟩⟩,
        ⟨⟨true,22020⟩,⟨true,21165⟩⟩, ⟨⟨false,2137⟩,⟨false,2842⟩⟩, ⟨⟨true,608⟩,⟨false,76⟩⟩,
        ⟨⟨true,208⟩,⟨false,469⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,14881252236283⟩,⟨false,14895892480340⟩⟩, [
        ⟨⟨false,14814950381038⟩,⟨false,14829618830588⟩⟩,
        ⟨⟨true,1334528278147⟩,⟨true,1331872339247⟩⟩,
        ⟨⟨false,132033872567⟩,⟨false,132409511037⟩⟩,
        ⟨⟨true,13496572628⟩,⟨true,13446763267⟩⟩, ⟨⟨false,1409782048⟩,⟨false,1416184054⟩⟩,
        ⟨⟨true,150647412⟩,⟨true,149838593⟩⟩, ⟨⟨false,16171442⟩,⟨false,16272993⟩⟩,
        ⟨⟨true,1772935⟩,⟨true,1759768⟩⟩, ⟨⟨false,193138⟩,⟨false,195381⟩⟩,
        ⟨⟨true,21906⟩,⟨true,21002⟩⟩, ⟨⟨false,2101⟩,⟨false,2859⟩⟩, ⟨⟨true,624⟩,⟨false,110⟩⟩], [
        ⟨⟨false,14881252236283⟩,⟨false,14895892480340⟩⟩,
        ⟨⟨true,1341284610694⟩,⟨true,1338625289211⟩⟩,
        ⟨⟨false,132741902699⟩,⟨false,133118524640⟩⟩,
        ⟨⟨true,13572000473⟩,⟨true,13522020506⟩⟩, ⟨⟨false,1417904720⟩,⟨false,1424332190⟩⟩,
        ⟨⟨true,151535052⟩,⟨true,150722682⟩⟩, ⟨⟨false,16268620⟩,⟨false,16370626⟩⟩,
        ⟨⟨true,1783738⟩,⟨true,1770500⟩⟩, ⟨⟨false,194342⟩,⟨false,196583⟩⟩,
        ⟨⟨true,22036⟩,⟨true,21133⟩⟩, ⟨⟨false,2121⟩,⟨false,2874⟩⟩, ⟨⟨true,624⟩,⟨false,108⟩⟩,
        ⟨⟨true,224⟩,⟨false,501⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,14883302165793⟩,⟨false,14897945215685⟩⟩, [
        ⟨⟨false,14816987092842⟩,⟨false,14831658350835⟩⟩,
        ⟨⟨true,1334296969741⟩,⟨true,1331640552320⟩⟩,
        ⟨⟨false,132060183061⟩,⟨false,132435894459⟩⟩,
        ⟨⟨true,13493575268⟩,⟨true,13443755370⟩⟩, ⟨⟨false,1410124033⟩,⟨false,1416527533⟩⟩,
        ⟨⟨true,150608351⟩,⟨true,149799288⟩⟩, ⟨⟨false,16175894⟩,⟨false,16277514⟩⟩,
        ⟨⟨true,1772446⟩,⟨true,1759228⟩⟩, ⟨⟨false,193173⟩,⟨false,195464⟩⟩,
        ⟨⟨true,21922⟩,⟨true,20970⟩⟩, ⟨⟨false,2085⟩,⟨false,2891⟩⟩, ⟨⟨true,640⟩,⟨false,142⟩⟩], [
        ⟨⟨false,14883302165793⟩,⟨false,14897945215685⟩⟩,
        ⟨⟨true,1341051796455⟩,⟨true,1338391995680⟩⟩,
        ⟨⟨false,132768385012⟩,⟨false,133145080099⟩⟩,
        ⟨⟨true,13568983479⟩,⟨true,13518992933⟩⟩, ⟨⟨false,1418248952⟩,⟨false,1424677922⟩⟩,
        ⟨⟨true,151495733⟩,⟨true,150683120⟩⟩, ⟨⟨false,16273100⟩,⟨false,16375178⟩⟩,
        ⟨⟨true,1783246⟩,⟨true,1769956⟩⟩, ⟨⟨false,194377⟩,⟨false,196667⟩⟩,
        ⟨⟨true,22052⟩,⟨true,21101⟩⟩, ⟨⟨false,2105⟩,⟨false,2906⟩⟩, ⟨⟨true,640⟩,⟨false,140⟩⟩,
        ⟨⟨true,240⟩,⟨false,533⟩⟩, ⟨⟨true,385⟩,⟨false,383⟩⟩, ⟨⟨true,256⟩,⟨false,512⟩⟩]⟩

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
        (hz : (⟨⟨true,746097175991⟩,⟨true,736280107886⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,746097175991⟩,⟨true,736280107886⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z18B0
