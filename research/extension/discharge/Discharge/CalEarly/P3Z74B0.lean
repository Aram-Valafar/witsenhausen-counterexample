import Discharge.CalEarly.P3Z74D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z74B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z74D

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

private def midA : Iv := ⟨⟨false,22635960204405⟩,⟨false,22637998252668⟩⟩
private def halfA : Iv := ⟨⟨false,4013575407786⟩,⟨false,4013638613792⟩⟩
private def midB : Iv := ⟨⟨false,30710795420303⟩,⟨false,30711846047438⟩⟩
private def halfB : Iv := ⟨⟨false,4060209180978⟩,⟨false,4061259808113⟩⟩
private def midDiff : Iv := ⟨⟨true,8074835215902⟩,⟨true,8073847794768⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4139439339798⟩,⟨true,4139384312513⟩⟩,
    ⟨⟨false,132025773160⟩,⟨false,132026696461⟩⟩, ⟨⟨false,1177566619⟩,⟨false,1177657453⟩⟩,
    ⟨⟨true,13615977⟩,⟨true,13615850⟩⟩, ⟨⟨true,1045735⟩,⟨true,1045642⟩⟩,
    ⟨⟨false,10911⟩,⟨false,10915⟩⟩, ⟨⟨false,1358⟩,⟨false,1361⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4139385533058⟩,⟨false,4139438155121⟩⟩,
    ⟨⟨false,128939729615⟩,⟨false,128975731472⟩⟩, ⟨⟨false,1402570868⟩,⟨false,1403239730⟩⟩,
    ⟨⟨true,11451421⟩,⟨true,11438913⟩⟩, ⟨⟨true,1209207⟩,⟨true,1207949⟩⟩,
    ⟨⟨false,4394⟩,⟨false,4417⟩⟩, ⟨⟨false,1776⟩,⟨false,1785⟩⟩, ⟨⟨false,19⟩,⟨false,23⟩⟩,
    ⟨⟨true,4⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1827665379178⟩,⟨false,1828266339186⟩⟩, [
        ⟨⟨false,1816196521676⟩,⟨false,1816803365825⟩⟩,
        ⟨⟨true,203716910015⟩,⟨true,203550939260⟩⟩,
        ⟨⟨false,22844442148⟩,⟨false,22874295045⟩⟩, ⟨⟨true,2571964317⟩,⟨true,2567321369⟩⟩,
        ⟨⟨false,288912461⟩,⟨false,289582914⟩⟩, ⟨⟨true,32648648⟩,⟨true,32556056⟩⟩,
        ⟨⟨false,3673399⟩,⟨false,3685829⟩⟩, ⟨⟨true,416665⟩,⟨true,415006⟩⟩,
        ⟨⟨false,46933⟩,⟨false,47176⟩⟩, ⟨⟨true,5366⟩,⟨true,5296⟩⟩,
        ⟨⟨false,577⟩,⟨false,631⟩⟩, ⟨⟨true,93⟩,⟨true,43⟩⟩], [
        ⟨⟨false,1827665379178⟩,⟨false,1828266339186⟩⟩,
        ⟨⟨true,205005807860⟩,⟨true,204839851306⟩⟩,
        ⟨⟨false,22989490501⟩,⟨false,23019416085⟩⟩, ⟨⟨true,2588325933⟩,⟨true,2583666259⟩⟩,
        ⟨⟨false,290756727⟩,⟨false,291430047⟩⟩, ⟨⟨true,32857452⟩,⟨true,32764421⟩⟩,
        ⟨⟨false,3696967⟩,⟨false,3709466⟩⟩, ⟨⟨true,419347⟩,⟨true,417674⟩⟩,
        ⟨⟨false,47235⟩,⟨false,47481⟩⟩, ⟨⟨true,5404⟩,⟨true,5327⟩⟩,
        ⟨⟨false,582⟩,⟨false,634⟩⟩, ⟨⟨true,94⟩,⟨true,43⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3158496081562⟩,⟨false,3159484073614⟩⟩, [
        ⟨⟨false,3140691272002⟩,⟨false,3141689392440⟩⟩,
        ⟨⟨true,333037712813⟩,⟨true,332762194068⟩⟩,
        ⟨⟨false,35472770490⟩,⟨false,35520473638⟩⟩, ⟨⟨true,3810883728⟩,⟨true,3803776980⟩⟩,
        ⟨⟨false,410192249⟩,⟨false,411176269⟩⟩, ⟨⟨true,44603628⟩,⟨true,44472968⟩⟩,
        ⟨⟨false,4846371⟩,⟨false,4863305⟩⟩, ⟨⟨true,532850⟩,⟨true,530642⟩⟩,
        ⟨⟨false,58335⟩,⟨false,58675⟩⟩, ⟨⟨true,6524⟩,⟨true,6402⟩⟩,
        ⟨⟨false,666⟩,⟨false,768⟩⟩, ⟨⟨true,129⟩,⟨true,30⟩⟩], [
        ⟨⟨false,3158496081562⟩,⟨false,3159484073614⟩⟩,
        ⟨⟨true,334946920698⟩,⟨true,334671471902⟩⟩,
        ⟨⟨false,35678668916⟩,⟨false,35726475381⟩⟩, ⟨⟨true,3833231141⟩,⟨true,3826101033⟩⟩,
        ⟨⟨false,412625052⟩,⟨false,413612957⟩⟩, ⟨⟨true,44870599⟩,⟨true,44739362⟩⟩,
        ⟨⟨false,4875669⟩,⟨false,4892687⟩⟩, ⟨⟨true,536102⟩,⟨true,533880⟩⟩,
        ⟨⟨false,58692⟩,⟨false,59040⟩⟩, ⟨⟨true,6570⟩,⟨true,6437⟩⟩,
        ⟨⟨false,671⟩,⟨false,771⟩⟩, ⟨⟨true,130⟩,⟨true,30⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4119520742891⟩,⟨false,4120751753020⟩⟩, [
        ⟨⟨false,4098401641369⟩,⟨false,4099645657473⟩⟩,
        ⟨⟨true,412566092857⟩,⟨true,412218590247⟩⟩,
        ⟨⟨false,42081731336⟩,⟨false,42139831566⟩⟩, ⟨⟨true,4363230564⟩,⟨true,4354879067⟩⟩,
        ⟨⟨false,456261092⟩,⟨false,457381617⟩⟩, ⟨⟨true,48478325⟩,⟨true,48333404⟩⟩,
        ⟨⟨false,5170618⟩,⟨false,5189025⟩⟩, ⟨⟨true,560305⟩,⟨true,557928⟩⟩,
        ⟨⟨false,60616⟩,⟨false,61015⟩⟩, ⟨⟨true,6745⟩,⟨true,6573⟩⟩,
        ⟨⟨false,658⟩,⟨false,809⟩⟩, ⟨⟨true,161⟩,⟨true,14⟩⟩], [
        ⟨⟨false,4119520742891⟩,⟨false,4120751753020⟩⟩,
        ⟨⟨true,414751621872⟩,⟨true,414404239165⟩⟩,
        ⟨⟨false,42310732902⟩,⟨false,42368948568⟩⟩, ⟨⟨true,4387516391⟩,⟨true,4379139119⟩⟩,
        ⟨⟨false,458856514⟩,⟨false,459981247⟩⟩, ⟨⟨true,48759023⟩,⟨true,48613492⟩⟩,
        ⟨⟨false,5201071⟩,⟨false,5219565⟩⟩, ⟨⟨true,563656⟩,⟨true,561264⟩⟩,
        ⟨⟨false,60984⟩,⟨false,61391⟩⟩, ⟨⟨true,6791⟩,⟨true,6609⟩⟩,
        ⟨⟨false,663⟩,⟨false,812⟩⟩, ⟨⟨true,162⟩,⟨true,14⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4807747966043⟩,⟨false,4809126927793⟩⟩, [
        ⟨⟨false,4785016734610⟩,⟨false,4786410532279⟩⟩,
        ⟨⟨true,459512669676⟩,⟨true,459117945045⟩⟩,
        ⟨⟨false,45297401766⟩,⟨false,45361358931⟩⟩, ⟨⟨true,4585127293⟩,⟨true,4576186678⟩⟩,
        ⟨⟨false,471547436⟩,⟨false,472721932⟩⟩, ⟨⟨true,49542651⟩,⟨true,49393013⟩⟩,
        ⟨⟨false,5244305⟩,⟨false,5263141⟩⟩, ⟨⟨true,565503⟩,⟨true,563050⟩⟩,
        ⟨⟨false,60952⟩,⟨false,61404⟩⟩, ⟨⟨true,6794⟩,⟨true,6574⟩⟩,
        ⟨⟨false,642⟩,⟨false,841⟩⟩, ⟨⟨true,193⟩,⟨false,2⟩⟩], [
        ⟨⟨false,4807747966043⟩,⟨false,4809126927793⟩⟩,
        ⟨⟨true,461809116472⟩,⟨true,461414543911⟩⟩,
        ⟨⟨false,45534067013⟩,⟨false,45598144057⟩⟩, ⟨⟨true,4609945138⟩,⟨true,4600977966⟩⟩,
        ⟨⟨false,474179810⟩,⟨false,475358602⟩⟩, ⟨⟨true,49825934⟩,⟨true,49675679⟩⟩,
        ⟨⟨false,5274940⟩,⟨false,5293862⟩⟩, ⟨⟨true,568868⟩,⟨true,566399⟩⟩,
        ⟨⟨false,61322⟩,⟨false,61780⟩⟩, ⟨⟨true,6840⟩,⟨true,6610⟩⟩,
        ⟨⟨false,647⟩,⟨false,844⟩⟩, ⟨⟨true,194⟩,⟨false,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5296529461180⟩,⟨false,5297994997354⟩⟩, [
        ⟨⟨false,5273091520797⟩,⟨false,5274572969367⟩⟩,
        ⟨⟨true,485692822662⟩,⟨true,485267100690⟩⟩,
        ⟨⟨false,46707125341⟩,⟨false,46774227190⟩⟩, ⟨⟨true,4661841676⟩,⟨true,4652647503⟩⟩,
        ⟨⟨false,475718812⟩,⟨false,476911867⟩⟩, ⟨⟨true,49772804⟩,⟨true,49621851⟩⟩,
        ⟨⟨false,5256912⟩,⟨false,5275867⟩⟩, ⟨⟨true,566233⟩,⟨true,563725⟩⟩,
        ⟨⟨false,60967⟩,⟨false,61467⟩⟩, ⟨⟨true,6826⟩,⟨true,6558⟩⟩,
        ⟨⟨false,626⟩,⟨false,873⟩⟩, ⟨⟨true,225⟩,⟨false,18⟩⟩], [
        ⟨⟨false,5296529461180⟩,⟨false,5297994997354⟩⟩,
        ⟨⟨true,488027583755⟩,⟨true,487602030189⟩⟩,
        ⟨⟨false,46945881752⟩,⟨false,47013104967⟩⟩, ⟨⟨true,4686774461⟩,⟨true,4677553518⟩⟩,
        ⟨⟨false,478357517⟩,⟨false,479554884⟩⟩, ⟨⟨true,50056438⟩,⟨true,49904866⟩⟩,
        ⟨⟨false,5287565⟩,⟨false,5306606⟩⟩, ⟨⟨true,569598⟩,⟨true,567075⟩⟩,
        ⟨⟨false,61337⟩,⟨false,61843⟩⟩, ⟨⟨true,6872⟩,⟨true,6594⟩⟩,
        ⟨⟨false,631⟩,⟨false,876⟩⟩, ⟨⟨true,226⟩,⟨false,18⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5640786838874⟩,⟨false,5642300336280⟩⟩, [
        ⟨⟨false,5617086365370⟩,⟨false,5618616342606⟩⟩,
        ⟨⟨true,499052760304⟩,⟨true,498606616253⟩⟩,
        ⟨⟨false,47230633148⟩,⟨false,47299298912⟩⟩, ⟨⟨true,4682715536⟩,⟨true,4673427605⟩⟩,
        ⟨⟨false,476552504⟩,⟨false,477750681⟩⟩, ⟨⟨true,49806865⟩,⟨true,49655620⟩⟩,
        ⟨⟨false,5258271⟩,⟨false,5277285⟩⟩, ⟨⟨true,566314⟩,⟨true,563757⟩⟩,
        ⟨⟨false,60951⟩,⟨false,61499⟩⟩, ⟨⟨true,6858⟩,⟨true,6542⟩⟩,
        ⟨⟨false,610⟩,⟨false,905⟩⟩, ⟨⟨true,257⟩,⟨false,34⟩⟩], [
        ⟨⟨false,5640786838874⟩,⟨false,5642300336280⟩⟩,
        ⟨⟨true,501397935976⟩,⟨true,500951966604⟩⟩,
        ⟨⟨false,47469807643⟩,⟨false,47538595201⟩⟩, ⟨⟨true,4707665311⟩,⟨true,4698350566⟩⟩,
        ⟨⟨false,479191902⟩,⟨false,480394392⟩⟩, ⟨⟨true,50090526⟩,⟨true,49938663⟩⟩,
        ⟨⟨false,5288925⟩,⟨false,5308024⟩⟩, ⟨⟨true,569680⟩,⟨true,567107⟩⟩,
        ⟨⟨false,61321⟩,⟨false,61875⟩⟩, ⟨⟨true,6904⟩,⟨true,6578⟩⟩,
        ⟨⟨false,615⟩,⟨false,908⟩⟩, ⟨⟨true,258⟩,⟨false,34⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5881243797044⟩,⟨false,5882781715246⟩⟩, [
        ⟨⟨false,5857472102784⟩,⟨false,5859026746480⟩⟩,
        ⟨⟨true,504814401035⟩,⟨true,504354710068⟩⟩,
        ⟨⟨false,47372469999⟩,⟨false,47441806777⟩⟩, ⟨⟨true,4686340592⟩,⟨true,4677026632⟩⟩,
        ⟨⟨false,476646045⟩,⟨false,477845178⟩⟩, ⟨⟨true,49809400⟩,⟨true,49658082⟩⟩,
        ⟨⟨false,5258314⟩,⟨false,5277376⟩⟩, ⟨⟨true,566346⟩,⟨true,563741⟩⟩,
        ⟨⟨false,60935⟩,⟨false,61531⟩⟩, ⟨⟨true,6890⟩,⟨true,6526⟩⟩,
        ⟨⟨false,594⟩,⟨false,937⟩⟩, ⟨⟨true,289⟩,⟨false,50⟩⟩], [
        ⟨⟨false,5881243797044⟩,⟨false,5882781715246⟩⟩,
        ⟨⟨true,507161382318⟩,⟨true,506701867459⟩⟩,
        ⟨⟨false,47611691468⟩,⟨false,47681150129⟩⟩, ⟨⟨true,4711291620⟩,⟨true,4701950836⟩⟩,
        ⟨⟨false,479285475⟩,⟨false,480488923⟩⟩, ⟨⟨true,50093061⟩,⟨true,49941126⟩⟩,
        ⟨⟨false,5288968⟩,⟨false,5308115⟩⟩, ⟨⟨true,569712⟩,⟨true,567091⟩⟩,
        ⟨⟨false,61305⟩,⟨false,61907⟩⟩, ⟨⟨true,6936⟩,⟨true,6562⟩⟩,
        ⟨⟨false,599⟩,⟨false,940⟩⟩, ⟨⟨true,290⟩,⟨false,50⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6047806221057⟩,⟨false,6049354774094⟩⟩, [
        ⟨⟨false,6024026204673⟩,⟨false,6025591541071⟩⟩,
        ⟨⟨true,506318757614⟩,⟨true,505849993177⟩⟩,
        ⟨⟨false,47388961746⟩,⟨false,47458486518⟩⟩, ⟨⟨true,4686545405⟩,⟨true,4677227999⟩⟩,
        ⟨⟨false,476648633⟩,⟨false,477847862⟩⟩, ⟨⟨true,49809463⟩,⟨true,49658096⟩⟩,
        ⟨⟨false,5258298⟩,⟨false,5277408⟩⟩, ⟨⟨true,566378⟩,⟨true,563725⟩⟩,
        ⟨⟨false,60919⟩,⟨false,61563⟩⟩, ⟨⟨true,6922⟩,⟨true,6510⟩⟩,
        ⟨⟨false,578⟩,⟨false,969⟩⟩, ⟨⟨true,321⟩,⟨false,66⟩⟩], [
        ⟨⟨false,6047806221057⟩,⟨false,6049354774094⟩⟩,
        ⟨⟨true,508665840442⟩,⟨true,508197252117⟩⟩,
        ⟨⟨false,47628184525⟩,⟨false,47697831192⟩⟩, ⟨⟨true,4711496450⟩,⟨true,4702152222⟩⟩,
        ⟨⟨false,479288064⟩,⟨false,480491607⟩⟩, ⟨⟨true,50093124⟩,⟨true,49941140⟩⟩,
        ⟨⟨false,5288952⟩,⟨false,5308147⟩⟩, ⟨⟨true,569744⟩,⟨true,567075⟩⟩,
        ⟨⟨false,61289⟩,⟨false,61939⟩⟩, ⟨⟨true,6968⟩,⟨true,6546⟩⟩,
        ⟨⟨false,583⟩,⟨false,972⟩⟩, ⟨⟨true,322⟩,⟨false,66⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6162224183116⟩,⟨false,6163779999492⟩⟩, [
        ⟨⟨false,6138441027449⟩,⟨false,6140013656485⟩⟩,
        ⟨⟨true,505635686152⟩,⟨true,505160760649⟩⟩,
        ⟨⟨false,47395169422⟩,⟨false,47464777062⟩⟩, ⟨⟨true,4686481726⟩,⟨true,4677163063⟩⟩,
        ⟨⟨false,476649316⟩,⟨false,477848605⟩⟩, ⟨⟨true,49809476⟩,⟨true,49658061⟩⟩,
        ⟨⟨false,5258282⟩,⟨false,5277440⟩⟩, ⟨⟨true,566395⟩,⟨true,563694⟩⟩,
        ⟨⟨false,60903⟩,⟨false,61595⟩⟩, ⟨⟨true,6939⟩,⟨true,6479⟩⟩,
        ⟨⟨false,562⟩,⟨false,1001⟩⟩, ⟨⟨true,338⟩,⟨false,97⟩⟩], [
        ⟨⟨false,6162224183116⟩,⟨false,6163779999492⟩⟩,
        ⟨⟨true,507982736682⟩,⟨true,507507987581⟩⟩,
        ⟨⟨false,47634392556⟩,⟨false,47704122090⟩⟩, ⟨⟨true,4711432767⟩,⟨true,4702087282⟩⟩,
        ⟨⟨false,479288747⟩,⟨false,480492350⟩⟩, ⟨⟨true,50093137⟩,⟨true,49941105⟩⟩,
        ⟨⟨false,5288936⟩,⟨false,5308179⟩⟩, ⟨⟨true,569761⟩,⟨true,567044⟩⟩,
        ⟨⟨false,61273⟩,⟨false,61971⟩⟩, ⟨⟨true,6985⟩,⟨true,6515⟩⟩,
        ⟨⟨false,567⟩,⟨false,1004⟩⟩, ⟨⟨true,339⟩,⟨false,97⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6240169093514⟩,⟨false,6241733139247⟩⟩, [
        ⟨⟨false,6216367870928⟩,⟨false,6217948810756⟩⟩,
        ⟨⟨true,503996174389⟩,⟨true,503517002073⟩⟩,
        ⟨⟨false,47431132015⟩,⟨false,47500909594⟩⟩, ⟨⟨true,4685662707⟩,⟨true,4676338107⟩⟩,
        ⟨⟨false,476668580⟩,⟨false,477868085⟩⟩, ⟨⟨true,49809033⟩,⟨true,49657567⟩⟩,
        ⟨⟨false,5258272⟩,⟨false,5277478⟩⟩, ⟨⟨true,566411⟩,⟨true,563662⟩⟩,
        ⟨⟨false,60887⟩,⟨false,61627⟩⟩, ⟨⟨true,6955⟩,⟨true,6447⟩⟩,
        ⟨⟨false,546⟩,⟨false,1033⟩⟩, ⟨⟨true,354⟩,⟨false,129⟩⟩], [
        ⟨⟨false,6240169093514⟩,⟨false,6241733139247⟩⟩,
        ⟨⟨true,506342813326⟩,⟨true,505863818494⟩⟩,
        ⟨⟨false,47670364837⟩,⟨false,47740264311⟩⟩, ⟨⟨true,4710613510⟩,⟨true,4701262092⟩⟩,
        ⟨⟨false,479308015⟩,⟨false,480511835⟩⟩, ⟨⟨true,50092694⟩,⟨true,49940610⟩⟩,
        ⟨⟨false,5288926⟩,⟨false,5308217⟩⟩, ⟨⟨true,569777⟩,⟨true,567012⟩⟩,
        ⟨⟨false,61257⟩,⟨false,62003⟩⟩, ⟨⟨true,7001⟩,⟨true,6483⟩⟩,
        ⟨⟨false,551⟩,⟨false,1036⟩⟩, ⟨⟨true,355⟩,⟨false,129⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6292827395127⟩,⟨false,6294399233677⟩⟩, [
        ⟨⟨false,6268991131786⟩,⟨false,6270579958960⟩⟩,
        ⟨⟨true,502092562416⟩,⟨true,501610426460⟩⟩,
        ⟨⟨false,47500992685⟩,⟨false,47570973712⟩⟩, ⟨⟨true,4683062745⟩,⟨true,4673727040⟩⟩,
        ⟨⟨false,476766621⟩,⟨false,477966730⟩⟩, ⟨⟨true,49805310⟩,⟨true,49653770⟩⟩,
        ⟨⟨false,5258393⟩,⟨false,5277647⟩⟩, ⟨⟨true,566427⟩,⟨true,563630⟩⟩,
        ⟨⟨false,60871⟩,⟨false,61659⟩⟩, ⟨⟨true,6971⟩,⟨true,6415⟩⟩,
        ⟨⟨false,530⟩,⟨false,1065⟩⟩, ⟨⟨true,370⟩,⟨false,161⟩⟩], [
        ⟨⟨false,6292827395127⟩,⟨false,6294399233677⟩⟩,
        ⟨⟨true,504437897262⟩,⟨true,503955940520⟩⟩,
        ⟨⟨false,47740274707⟩,⟨false,47810377614⟩⟩, ⟨⟨true,4708011669⟩,⟨true,4698649141⟩⟩,
        ⟨⟨false,479406130⟩,⟨false,480610555⟩⟩, ⟨⟨true,50088969⟩,⟨true,49936810⟩⟩,
        ⟨⟨false,5289047⟩,⟨false,5308386⟩⟩, ⟨⟨true,569793⟩,⟨true,566980⟩⟩,
        ⟨⟨false,61241⟩,⟨false,62035⟩⟩, ⟨⟨true,7017⟩,⟨true,6451⟩⟩,
        ⟨⟨false,535⟩,⟨false,1068⟩⟩, ⟨⟨true,371⟩,⟨false,161⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6328107629699⟩,⟨false,6329686196484⟩⟩, [
        ⟨⟨false,6304224406961⟩,⟨false,6305820049594⟩⟩,
        ⟨⟨true,500282447399⟩,⟨true,499798221116⟩⟩,
        ⟨⟨false,47594659392⟩,⟨false,47664841735⟩⟩, ⟨⟨true,4678180944⟩,⟨true,4668830169⟩⟩,
        ⟨⟨false,477022829⟩,⟨false,478224010⟩⟩, ⟨⟨true,49791793⟩,⟨true,49640140⟩⟩,
        ⟨⟨false,5259090⟩,⟨false,5278395⟩⟩, ⟨⟨true,566412⟩,⟨true,563567⟩⟩,
        ⟨⟨false,60855⟩,⟨false,61691⟩⟩, ⟨⟨true,6987⟩,⟨true,6383⟩⟩,
        ⟨⟨false,514⟩,⟨false,1097⟩⟩, ⟨⟨true,386⟩,⟨false,193⟩⟩], [
        ⟨⟨false,6328107629699⟩,⟨false,6329686196484⟩⟩,
        ⟨⟨true,502625334878⟩,⟨true,502141289816⟩⟩,
        ⟨⟨false,47834069871⟩,⟨false,47904374102⟩⟩, ⟨⟨true,4703123078⟩,⟨true,4693745474⟩⟩,
        ⟨⟨false,479662694⟩,⟨false,480868194⟩⟩, ⟨⟨true,50075433⟩,⟨true,49923159⟩⟩,
        ⟨⟨false,5289744⟩,⟨false,5309135⟩⟩, ⟨⟨true,569778⟩,⟨true,566917⟩⟩,
        ⟨⟨false,61225⟩,⟨false,62067⟩⟩, ⟨⟨true,7033⟩,⟨true,6419⟩⟩,
        ⟨⟨false,519⟩,⟨false,1100⟩⟩, ⟨⟨true,387⟩,⟨false,193⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6351548925232⟩,⟨false,6353132971167⟩⟩, [
        ⟨⟨false,6327613403320⟩,⟨false,6329214596468⟩⟩,
        ⟨⟨true,498723785024⟩,⟨true,498238072475⟩⟩,
        ⟨⟨false,47698977172⟩,⟨false,47769340707⟩⟩, ⟨⟨true,4671168879⟩,⟨true,4661800666⟩⟩,
        ⟨⟨false,477496175⟩,⟨false,478698915⟩⟩, ⟨⟨true,49759725⟩,⟨true,49607900⟩⟩,
        ⟨⟨false,5261251⟩,⟨false,5280612⟩⟩, ⟨⟨true,566288⟩,⟨true,563392⟩⟩,
        ⟨⟨false,60841⟩,⟨false,61725⟩⟩, ⟨⟨true,7003⟩,⟨true,6351⟩⟩,
        ⟨⟨false,498⟩,⟨false,1129⟩⟩, ⟨⟨true,402⟩,⟨false,225⟩⟩], [
        ⟨⟨false,6351548925232⟩,⟨false,6353132971167⟩⟩,
        ⟨⟨true,501063157135⟩,⟨true,500577627719⟩⟩,
        ⟨⟨false,47938624972⟩,⟨false,48009110428⟩⟩, ⟨⟨true,4696094925⟩,⟨true,4686699870⟩⟩,
        ⟨⟨false,480137136⟩,⟨false,481344195⟩⟩, ⟨⟨true,50043291⟩,⟨true,49890843⟩⟩,
        ⟨⟨false,5291910⟩,⟨false,5311360⟩⟩, ⟨⟨true,569651⟩,⟨true,566742⟩⟩,
        ⟨⟨false,61211⟩,⟨false,62101⟩⟩, ⟨⟨true,7049⟩,⟨true,6387⟩⟩,
        ⟨⟨false,503⟩,⟨false,1132⟩⟩, ⟨⟨true,403⟩,⟨false,225⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6366994969865⟩,⟨false,6368583295611⟩⟩, [
        ⟨⟨false,6343007428936⟩,⟨false,6344612955633⟩⟩,
        ⟨⟨true,497461932030⟩,⟨true,496975147002⟩⟩,
        ⟨⟨false,47802707116⟩,⟨false,47873224955⟩⟩, ⟨⟨true,4662617116⟩,⟨true,4653230849⟩⟩,
        ⟨⟨false,478203229⟩,⟨false,479407910⟩⟩, ⟨⟨true,49701118⟩,⟨true,49549055⟩⟩,
        ⟨⟨false,5266105⟩,⟨false,5285530⟩⟩, ⟨⟨true,565906⟩,⟨true,562958⟩⟩,
        ⟨⟨false,60851⟩,⟨false,61783⟩⟩, ⟨⟨true,7019⟩,⟨true,6319⟩⟩,
        ⟨⟨false,482⟩,⟨false,1161⟩⟩, ⟨⟨true,418⟩,⟨false,257⟩⟩], [
        ⟨⟨false,6366994969865⟩,⟨false,6368583295611⟩⟩,
        ⟨⟨true,499797015513⟩,⟨true,499310415397⟩⟩,
        ⟨⟨false,48042709499⟩,⟨false,48113349340⟩⟩, ⟨⟨true,4687513763⟩,⟨true,4678100631⟩⟩,
        ⟨⟨false,480846632⟩,⟨false,482055639⟩⟩, ⟨⟨true,49984481⟩,⟨true,49831793⟩⟩,
        ⟨⟨false,5296776⟩,⟨false,5316295⟩⟩, ⟨⟨true,569265⟩,⟨true,566307⟩⟩,
        ⟨⟨false,61221⟩,⟨false,62160⟩⟩, ⟨⟨true,7065⟩,⟨true,6355⟩⟩,
        ⟨⟨false,487⟩,⟨false,1164⟩⟩, ⟨⟨true,419⟩,⟨false,257⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6377088393202⟩,⟨false,6378679956255⟩⟩, [
        ⟨⟨false,6353052976737⟩,⟨false,6354661778564⟩⟩,
        ⟨⟨true,496483872939⟩,⟨true,495996300851⟩⟩,
        ⟨⟨false,47898127928⟩,⟨false,47968772453⟩⟩, ⟨⟨true,4653288542⟩,⟨true,4643884900⟩⟩,
        ⟨⟨false,479117095⟩,⟨false,480323967⟩⟩, ⟨⟨true,49611428⟩,⟨true,49459062⟩⟩,
        ⟨⟨false,5274904⟩,⟨false,5294408⟩⟩, ⟨⟨true,565058⟩,⟨true,562061⟩⟩,
        ⟨⟨false,60912⟩,⟨false,61893⟩⟩, ⟨⟨true,7035⟩,⟨true,6287⟩⟩,
        ⟨⟨false,466⟩,⟨false,1193⟩⟩, ⟨⟨true,434⟩,⟨false,289⟩⟩], [
        ⟨⟨false,6377088393202⟩,⟨false,6378679956255⟩⟩,
        ⟨⟨true,498814275891⟩,⟨true,498326890023⟩⟩,
        ⟨⟨false,48138588836⟩,⟨false,48209355485⟩⟩, ⟨⟨true,4678140179⟩,⟨true,4668709633⟩⟩,
        ⟨⟨false,481764927⟩,⟨false,482976129⟩⟩, ⟨⟨true,49894354⟩,⟨true,49741361⟩⟩,
        ⟨⟨false,5305619⟩,⟨false,5325218⟩⟩, ⟨⟨true,568415⟩,⟨true,565406⟩⟩,
        ⟨⟨false,61283⟩,⟨false,62270⟩⟩, ⟨⟨true,7081⟩,⟨true,6323⟩⟩,
        ⟨⟨false,471⟩,⟨false,1196⟩⟩, ⟨⟨true,435⟩,⟨false,289⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6383629409316⟩,⟨false,6385223357879⟩⟩, [
        ⟨⟨false,6359552396949⟩,⟨false,6361163609230⟩⟩,
        ⟨⟨true,495750627978⟩,⟨true,495262480741⟩⟩,
        ⟨⟨false,47980977688⟩,⟨false,48051723399⟩⟩, ⟨⟨true,4643912919⟩,⟨true,4634493427⟩⟩,
        ⟨⟨false,480179713⟩,⟨false,481388904⟩⟩, ⟨⟨true,49490822⟩,⟨true,49338100⟩⟩,
        ⟨⟨false,5288593⟩,⟨false,5308189⟩⟩, ⟨⟨true,563520⟩,⟨true,560471⟩⟩,
        ⟨⟨false,61066⟩,⟨false,62095⟩⟩, ⟨⟨true,7039⟩,⟨true,6243⟩⟩,
        ⟨⟨false,450⟩,⟨false,1225⟩⟩, ⟨⟨true,450⟩,⟨false,321⟩⟩], [
        ⟨⟨false,6383629409316⟩,⟨false,6385223357879⟩⟩,
        ⟨⟨true,498076323640⟩,⟨true,497588363398⟩⟩,
        ⟨⟨false,48221972118⟩,⟨false,48292840132⟩⟩, ⟨⟨true,4668703990⟩,⟨true,4659257548⟩⟩,
        ⟨⟨false,482834432⟩,⟨false,484047960⟩⟩, ⟨⟨true,49772965⟩,⟨true,49619614⟩⟩,
        ⟨⟨false,5319399⟩,⟨false,5339086⟩⟩, ⟨⟨true,566867⟩,⟨true,563804⟩⟩,
        ⟨⟨false,61438⟩,⟨false,62474⟩⟩, ⟨⟨true,7085⟩,⟨true,6278⟩⟩,
        ⟨⟨false,455⟩,⟨false,1228⟩⟩, ⟨⟨true,451⟩,⟨false,321⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5215280170864⟩,⟨false,5221561215752⟩⟩, [
        ⟨⟨false,5184027772155⟩,⟨false,5190313545019⟩⟩,
        ⟨⟨true,568702104833⟩,⟨true,567580194307⟩⟩,
        ⟨⟨false,62226000753⟩,⟨false,62397208501⟩⟩, ⟨⟨true,6855336871⟩,⟨true,6831176051⟩⟩,
        ⟨⟨false,750915954⟩,⟨false,754169803⟩⟩, ⟨⟨true,83076623⟩,⟨true,82651724⟩⟩,
        ⟨⟨false,9108953⟩,⟨false,9163267⟩⟩, ⟨⟨true,1012004⟩,⟨true,1005137⟩⟩,
        ⟨⟨false,111037⟩,⟨false,111920⟩⟩, ⟨⟨true,12410⟩,⟨true,12261⟩⟩,
        ⟨⟨false,1337⟩,⟨false,1401⟩⟩, ⟨⟨true,180⟩,⟨true,124⟩⟩], [
        ⟨⟨false,5215280170864⟩,⟨false,5221561215752⟩⟩,
        ⟨⟨true,572135192461⟩,⟨true,571011111949⟩⟩,
        ⟨⟨false,62603146767⟩,⟨false,62774892629⟩⟩, ⟨⟨true,6896941509⟩,⟨true,6872688045⟩⟩,
        ⟨⟨false,755490985⟩,⟨false,758758780⟩⟩, ⟨⟨true,83583427⟩,⟨true,83156575⟩⟩,
        ⟨⟨false,9164731⟩,⟨false,9219308⟩⟩, ⟨⟨true,1018207⟩,⟨true,1011309⟩⟩,
        ⟨⟨false,111719⟩,⟨false,112609⟩⟩, ⟨⟨true,12488⟩,⟨true,12339⟩⟩,
        ⟨⟨false,1342⟩,⟨false,1408⟩⟩, ⟨⟨true,181⟩,⟨true,126⟩⟩, ⟨⟨true,10⟩,⟨false,44⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8521720871313⟩,⟨false,8531492739309⟩⟩, [
        ⟨⟨false,8475403820978⟩,⟨false,8485186520424⟩⟩,
        ⟨⟨true,883314394272⟩,⟨true,881597547119⟩⟩,
        ⟨⟨false,92238932358⟩,⟨false,92492391025⟩⟩, ⟨⟨true,9739322232⟩,⟨true,9704815225⟩⟩,
        ⟨⟨false,1026538048⟩,⟨false,1031025151⟩⟩, ⟨⟨true,109700077⟩,⟨true,109133141⟩⟩,
        ⟨⟨false,11657533⟩,⟨false,11727846⟩⟩, ⟨⟨true,1259471⟩,⟨true,1250801⟩⟩,
        ⟨⟨false,134741⟩,⟨false,135852⟩⟩, ⟨⟨true,14749⟩,⟨true,14531⟩⟩,
        ⟨⟨false,1534⟩,⟨false,1651⟩⟩, ⟨⟨true,227⟩,⟨true,119⟩⟩], [
        ⟨⟨false,8521720871313⟩,⟨false,8531492739309⟩⟩,
        ⟨⟨true,888190537055⟩,⟨true,886470866232⟩⟩,
        ⟨⟨false,92754425854⟩,⟨false,93008605973⟩⟩, ⟨⟨true,9794248612⟩,⟨true,9759619578⟩⟩,
        ⟨⟨false,1032392360⟩,⟨false,1036897385⟩⟩, ⟨⟨true,110330701⟩,⟨true,109761313⟩⟩,
        ⟨⟨false,11725217⟩,⟨false,11795853⟩⟩, ⟨⟨true,1266833⟩,⟨true,1258126⟩⟩,
        ⟨⟨false,135536⟩,⟨false,136653⟩⟩, ⟨⟨true,14839⟩,⟨true,14619⟩⟩,
        ⟨⟨false,1540⟩,⟨false,1660⟩⟩, ⟨⟨true,228⟩,⟨true,121⟩⟩, ⟨⟨true,26⟩,⟨false,76⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10600192469490⟩,⟨false,10611850019712⟩⟩, [
        ⟨⟨false,10546998044511⟩,⟨false,10558671230646⟩⟩,
        ⟨⟨true,1051928099274⟩,⟨true,1049901777616⟩⟩,
        ⟨⟨false,105946828787⟩,⟨false,106238443186⟩⟩,
        ⟨⟨true,10862734396⟩,⟨true,10824033748⟩⟩, ⟨⟨false,1118140542⟩,⟨false,1123060888⟩⟩,
        ⟨⟨true,117258110⟩,⟨true,116648070⟩⟩, ⟨⟨false,12275456⟩,⟨false,12349974⟩⟩,
        ⟨⟨true,1310811⟩,⟨true,1301708⟩⟩, ⟨⟨false,138924⟩,⟨false,140119⟩⟩,
        ⟨⟨true,15126⟩,⟨true,14852⟩⟩, ⟨⟨false,1538⟩,⟨false,1704⟩⟩, ⟨⟨true,259⟩,⟨true,103⟩⟩], [
        ⟨⟨false,10600192469490⟩,⟨false,10611850019712⟩⟩,
        ⟨⟨true,1057365916173⟩,⟨true,1055336622537⟩⟩,
        ⟨⟨false,106508280719⟩,⟨false,106800673789⟩⟩,
        ⟨⟨true,10921439632⟩,⟨true,10882608494⟩⟩, ⟨⟨false,1124304887⟩,⟨false,1129244169⟩⟩,
        ⟨⟨true,117914392⟩,⟨true,117301793⟩⟩, ⟨⟨false,12345248⟩,⟨false,12420103⟩⟩,
        ⟨⟨true,1318348⟩,⟨true,1309210⟩⟩, ⟨⟨false,139735⟩,⟨false,140933⟩⟩,
        ⟨⟨true,15217⟩,⟨true,14943⟩⟩, ⟨⟨false,1544⟩,⟨false,1713⟩⟩, ⟨⟨true,260⟩,⟨true,105⟩⟩,
        ⟨⟨true,42⟩,⟨false,108⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11895663517586⟩,⟨false,11908304063802⟩⟩, [
        ⟨⟨false,11839548065614⟩,⟨false,11852207350153⟩⟩,
        ⟨⟨true,1138686785027⟩,⟨true,1136502085479⟩⟩,
        ⟨⟨false,111770600352⟩,⟨false,112079226116⟩⟩,
        ⟨⟨true,11257390205⟩,⟨true,11217101631⟩⟩, ⟨⟨false,1144764255⟩,⟨false,1149822692⟩⟩,
        ⟨⟨true,119079150⟩,⟨true,118457574⟩⟩, ⟨⟨false,12398836⟩,⟨false,12474317⟩⟩,
        ⟨⟨true,1319347⟩,⟨true,1310131⟩⟩, ⟨⟨false,139478⟩,⟨false,140728⟩⟩,
        ⟨⟨true,15190⟩,⟨true,14866⟩⟩, ⟨⟨false,1522⟩,⟨false,1736⟩⟩, ⟨⟨true,291⟩,⟨true,87⟩⟩], [
        ⟨⟨false,11895663517586⟩,⟨false,11908304063802⟩⟩,
        ⟨⟨true,1144321765310⟩,⟨true,1142134082378⟩⟩,
        ⟨⟨false,112345406087⟩,⟨false,112654826590⟩⟩,
        ⟨⟨true,11317005216⟩,⟨true,11276583990⟩⟩, ⟨⟨false,1150990494⟩,⟨false,1156068084⟩⟩,
        ⟨⟨true,119739687⟩,⟨true,119115529⟩⟩, ⟨⟨false,12468919⟩,⟨false,12544739⟩⟩,
        ⟨⟨true,1326903⟩,⟨true,1317649⟩⟩, ⟨⟨false,140291⟩,⟨false,141543⟩⟩,
        ⟨⟨true,15282⟩,⟨true,14957⟩⟩, ⟨⟨false,1528⟩,⟨false,1745⟩⟩, ⟨⟨true,292⟩,⟨true,89⟩⟩,
        ⟨⟨true,58⟩,⟨false,140⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12696256149451⟩,⟨false,12709385388298⟩⟩, [
        ⟨⟨false,12639021411828⟩,⟨false,12652171111353⟩⟩,
        ⟨⟨true,1180877911413⟩,⟨true,1178613353897⟩⟩,
        ⟨⟨false,114002258581⟩,⟨false,114318068822⟩⟩,
        ⟨⟨true,11376897731⟩,⟨true,11336063946⟩⟩, ⟨⟨false,1151141690⟩,⟨false,1156238341⟩⟩,
        ⟨⟨true,119425464⟩,⟨true,118801300⟩⟩, ⟨⟨false,12417441⟩,⟨false,12493124⟩⟩,
        ⟨⟨true,1320395⟩,⟨true,1311119⟩⟩, ⟨⟨false,139508⟩,⟨false,140808⟩⟩,
        ⟨⟨true,15222⟩,⟨true,14850⟩⟩, ⟨⟨false,1506⟩,⟨false,1768⟩⟩, ⟨⟨true,323⟩,⟨true,71⟩⟩], [
        ⟨⟨false,12696256149451⟩,⟨false,12709385388298⟩⟩,
        ⟨⟨true,1186572547152⟩,⟨true,1184305016318⟩⟩,
        ⟨⟨false,114580262934⟩,⟨false,114896871873⟩⟩,
        ⟨⟨true,11436685610⟩,⟨true,11395718716⟩⟩, ⟨⟨false,1157377271⟩,⟨false,1162493115⟩⟩,
        ⟨⟨true,120086514⟩,⟨true,119459764⟩⟩, ⟨⟨false,12487555⟩,⟨false,12563573⟩⟩,
        ⟨⟨true,1327953⟩,⟨true,1318640⟩⟩, ⟨⟨false,140321⟩,⟨false,141623⟩⟩,
        ⟨⟨true,15314⟩,⟨true,14941⟩⟩, ⟨⟨false,1512⟩,⟨false,1777⟩⟩, ⟨⟨true,324⟩,⟨true,73⟩⟩,
        ⟨⟨true,74⟩,⟨false,172⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,13186820206700⟩,⟨false,13200176136395⟩⟩, [
        ⟨⟨false,13129221125592⟩,⟨false,13142598334454⟩⟩,
        ⟨⟨true,1199676148807⟩,⟨true,1197371659622⟩⟩,
        ⟨⟨false,114728443616⟩,⟨false,115047057356⟩⟩,
        ⟨⟨true,11405481576⟩,⟨true,11364486889⟩⟩, ⟨⟨false,1152265643⟩,⟨false,1157370789⟩⟩,
        ⟨⟨true,119470778⟩,⟨true,118846157⟩⟩, ⟨⟨false,12419226⟩,⟨false,12494976⟩⟩,
        ⟨⟨true,1320494⟩,⟨true,1311168⟩⟩, ⟨⟨false,139492⟩,⟨false,140840⟩⟩,
        ⟨⟨true,15254⟩,⟨true,14834⟩⟩, ⟨⟨false,1490⟩,⟨false,1800⟩⟩, ⟨⟨true,355⟩,⟨true,55⟩⟩], [
        ⟨⟨false,13186820206700⟩,⟨false,13200176136395⟩⟩,
        ⟨⟨true,1205385038842⟩,⟨true,1203077582334⟩⟩,
        ⟨⟨false,115307011879⟩,⟨false,115626425147⟩⟩,
        ⟨⟨true,11465292048⟩,⟨true,11424164170⟩⟩, ⟨⟨false,1158502132⟩,⟨false,1163626474⟩⟩,
        ⟨⟨true,120131864⟩,⟨true,119504658⟩⟩, ⟨⟨false,12489343⟩,⟨false,12565425⟩⟩,
        ⟨⟨true,1328052⟩,⟨true,1318689⟩⟩, ⟨⟨false,140305⟩,⟨false,141655⟩⟩,
        ⟨⟨true,15346⟩,⟨true,14925⟩⟩, ⟨⟨false,1496⟩,⟨false,1809⟩⟩, ⟨⟨true,356⟩,⟨true,57⟩⟩,
        ⟨⟨true,90⟩,⟨false,204⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13484864025426⟩,⟨false,13498313499439⟩⟩, [
        ⟨⟨false,13427177732362⟩,⟨false,13440648794949⟩⟩,
        ⟨⟨true,1206781186254⟩,⟨true,1204456651749⟩⟩,
        ⟨⟨false,114902055517⟩,⟨false,115221618097⟩⟩,
        ⟨⟨true,11409886416⟩,⟨true,11368855769⟩⟩, ⟨⟨false,1152378120⟩,⟨false,1157484551⟩⟩,
        ⟨⟨true,119473793⟩,⟨true,118849092⟩⟩, ⟨⟨false,12419280⟩,⟨false,12495081⟩⟩,
        ⟨⟨true,1320526⟩,⟨true,1311152⟩⟩, ⟨⟨false,139476⟩,⟨false,140872⟩⟩,
        ⟨⟨true,15286⟩,⟨true,14818⟩⟩, ⟨⟨false,1474⟩,⟨false,1832⟩⟩, ⟨⟨true,387⟩,⟨true,39⟩⟩], [
        ⟨⟨false,13484864025426⟩,⟨false,13498313499439⟩⟩,
        ⟨⟨true,1212492269359⟩,⟨true,1210164768970⟩⟩,
        ⟨⟨false,115480680286⟩,⟨false,115801042524⟩⟩,
        ⟨⟨true,11469698380⟩,⟨true,11428534534⟩⟩, ⟨⟨false,1158614651⟩,⟨false,1163740275⟩⟩,
        ⟨⟨true,120134881⟩,⟨true,119507595⟩⟩, ⟨⟨false,12489397⟩,⟨false,12565530⟩⟩,
        ⟨⟨true,1328084⟩,⟨true,1318673⟩⟩, ⟨⟨false,140289⟩,⟨false,141687⟩⟩,
        ⟨⟨true,15378⟩,⟨true,14909⟩⟩, ⟨⟨false,1480⟩,⟨false,1841⟩⟩, ⟨⟨true,388⟩,⟨true,41⟩⟩,
        ⟨⟨true,106⟩,⟨false,236⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13664405492737⟩,⟨false,13677884714789⟩⟩, [
        ⟨⟨false,13606709933918⟩,⟨false,13620210808182⟩⟩,
        ⟨⟨true,1208444972128⟩,⟨true,1206110138875⟩⟩,
        ⟨⟨false,114920414559⟩,⟨false,115240193386⟩⟩,
        ⟨⟨true,11410114738⟩,⟨true,11369080116⟩⟩, ⟨⟨false,1152380998⟩,⟨false,1157487536⟩⟩,
        ⟨⟨true,119473860⟩,⟨true,118849110⟩⟩, ⟨⟨false,12419264⟩,⟨false,12495113⟩⟩,
        ⟨⟨true,1320558⟩,⟨true,1311136⟩⟩, ⟨⟨false,139460⟩,⟨false,140904⟩⟩,
        ⟨⟨true,15318⟩,⟨true,14802⟩⟩, ⟨⟨false,1458⟩,⟨false,1864⟩⟩, ⟨⟨true,419⟩,⟨true,23⟩⟩], [
        ⟨⟨false,13664405492737⟩,⟨false,13677884714789⟩⟩,
        ⟨⟨true,1214156168404⟩,⟨true,1211818369265⟩⟩,
        ⟨⟨false,115499040788⟩,⟨false,115819619284⟩⟩,
        ⟨⟨true,11469926722⟩,⟨true,11428758900⟩⟩, ⟨⟨false,1158617530⟩,⟨false,1163743261⟩⟩,
        ⟨⟨true,120134948⟩,⟨true,119507613⟩⟩, ⟨⟨false,12489381⟩,⟨false,12565562⟩⟩,
        ⟨⟨true,1328116⟩,⟨true,1318657⟩⟩, ⟨⟨false,140273⟩,⟨false,141719⟩⟩,
        ⟨⟨true,15410⟩,⟨true,14893⟩⟩, ⟨⟨false,1464⟩,⟨false,1873⟩⟩, ⟨⟨true,420⟩,⟨true,25⟩⟩,
        ⟨⟨true,122⟩,⟨false,268⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13771636291763⟩,⟨false,13785132281267⟩⟩, [
        ⟨⟨false,13713938199961⟩,⟨false,13727455867531⟩⟩,
        ⟨⟨true,1207867491070⟩,⟨true,1205526703853⟩⟩,
        ⟨⟨false,114925418481⟩,⟨false,115245269474⟩⟩,
        ⟨⟨true,11410065962⟩,⟨true,11369030310⟩⟩, ⟨⟨false,1152381491⟩,⟨false,1157488085⟩⟩,
        ⟨⟨true,119473875⟩,⟨true,118849077⟩⟩, ⟨⟨false,12419248⟩,⟨false,12495145⟩⟩,
        ⟨⟨true,1320575⟩,⟨true,1311105⟩⟩, ⟨⟨false,139444⟩,⟨false,140936⟩⟩,
        ⟨⟨true,15335⟩,⟨true,14771⟩⟩, ⟨⟨false,1442⟩,⟨false,1896⟩⟩, ⟨⟨true,436⟩,⟨false,8⟩⟩], [
        ⟨⟨false,13771636291763⟩,⟨false,13785132281267⟩⟩,
        ⟨⟨true,1213578662590⟩,⟨true,1211234909712⟩⟩,
        ⟨⟨false,115504044965⟩,⟨false,115824695636⟩⟩,
        ⟨⟨true,11469877944⟩,⟨true,11428709092⟩⟩, ⟨⟨false,1158618023⟩,⟨false,1163743810⟩⟩,
        ⟨⟨true,120134963⟩,⟨true,119507580⟩⟩, ⟨⟨false,12489365⟩,⟨false,12565594⟩⟩,
        ⟨⟨true,1328133⟩,⟨true,1318626⟩⟩, ⟨⟨false,140257⟩,⟨false,141751⟩⟩,
        ⟨⟨true,15427⟩,⟨true,14862⟩⟩, ⟨⟨false,1448⟩,⟨false,1905⟩⟩, ⟨⟨true,437⟩,⟨false,6⟩⟩,
        ⟨⟨true,138⟩,⟨false,300⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13835131097977⟩,⟨false,13848647062882⟩⟩, [
        ⟨⟨false,13777419521989⟩,⟨false,13790957232784⟩⟩,
        ⟨⟨true,1206590552566⟩,⟨true,1204245791741⟩⟩,
        ⟨⟨false,114952241147⟩,⟨false,115272241273⟩⟩,
        ⟨⟨true,11409479954⟩,⟨true,11368439450⟩⟩, ⟨⟨false,1152394725⟩,⟨false,1157501504⟩⟩,
        ⟨⟨true,119473591⟩,⟨true,118848741⟩⟩, ⟨⟨false,12419234⟩,⟨false,12495179⟩⟩,
        ⟨⟨true,1320591⟩,⟨true,1311073⟩⟩, ⟨⟨false,139428⟩,⟨false,140968⟩⟩,
        ⟨⟨true,15351⟩,⟨true,14739⟩⟩, ⟨⟨false,1426⟩,⟨false,1928⟩⟩, ⟨⟨true,452⟩,⟨false,40⟩⟩], [
        ⟨⟨false,13835131097977⟩,⟨false,13848647062882⟩⟩,
        ⟨⟨true,1212301429446⟩,⟨true,1209953703733⟩⟩,
        ⟨⟨false,115530874296⟩,⟨false,115851674097⟩⟩,
        ⟨⟨true,11469291779⟩,⟨true,11428118077⟩⟩, ⟨⟨false,1158631262⟩,⟨false,1163757231⟩⟩,
        ⟨⟨true,120134679⟩,⟨true,119507244⟩⟩, ⟨⟨false,12489351⟩,⟨false,12565628⟩⟩,
        ⟨⟨true,1328149⟩,⟨true,1318594⟩⟩, ⟨⟨false,140241⟩,⟨false,141783⟩⟩,
        ⟨⟨true,15443⟩,⟨true,14830⟩⟩, ⟨⟨false,1432⟩,⟨false,1937⟩⟩, ⟨⟨true,453⟩,⟨false,38⟩⟩,
        ⟨⟨true,154⟩,⟨false,332⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13872409403033⟩,⟨false,13885943161348⟩⟩, [
        ⟨⟨false,13814674685329⟩,⟨false,13828230258931⟩⟩,
        ⟨⟨true,1205289449889⟩,⟨true,1202941920252⟩⟩,
        ⟨⟨false,114998352267⟩,⟨false,115318527961⟩⟩,
        ⟨⟨true,11407822037⟩,⟨true,11366772591⟩⟩, ⟨⟨false,1152455144⟩,⟨false,1157562389⟩⟩,
        ⟨⟨true,119471384⟩,⟨true,118846464⟩⟩, ⟨⟨false,12419292⟩,⟨false,12495286⟩⟩,
        ⟨⟨true,1320607⟩,⟨true,1311041⟩⟩, ⟨⟨false,139412⟩,⟨false,141000⟩⟩,
        ⟨⟨true,15367⟩,⟨true,14707⟩⟩, ⟨⟨false,1410⟩,⟨false,1960⟩⟩, ⟨⟨true,468⟩,⟨false,72⟩⟩], [
        ⟨⟨false,13872409403033⟩,⟨false,13885943161348⟩⟩,
        ⟨⟨true,1210999494781⟩,⟨true,1208649001290⟩⟩,
        ⟨⟨false,115577015746⟩,⟨false,115897991127⟩⟩,
        ⟨⟨true,11467632740⟩,⟨true,11426450096⟩⟩, ⟨⟨false,1158691723⟩,⟨false,1163818158⟩⟩,
        ⟨⟨true,120132470⟩,⟨true,119504966⟩⟩, ⟨⟨false,12489409⟩,⟨false,12565735⟩⟩,
        ⟨⟨true,1328165⟩,⟨true,1318562⟩⟩, ⟨⟨false,140225⟩,⟨false,141815⟩⟩,
        ⟨⟨true,15459⟩,⟨true,14798⟩⟩, ⟨⟨false,1416⟩,⟨false,1969⟩⟩, ⟨⟨true,469⟩,⟨false,70⟩⟩,
        ⟨⟨true,170⟩,⟨false,364⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13894110086304⟩,⟨false,13907657830970⟩⟩, [
        ⟨⟨false,13836348197648⟩,⟨false,13849917811804⟩⟩,
        ⟨⟨true,1204209856491⟩,⟨true,1201860355374⟩⟩,
        ⟨⟨false,115052520456⟩,⟨false,115372865337⟩⟩,
        ⟨⟨true,11405084237⟩,⟨true,11364022836⟩⟩, ⟨⟨false,1152594499⟩,⟨false,1157702558⟩⟩,
        ⟨⟨true,119464262⟩,⟨true,118839249⟩⟩, ⟨⟨false,12419637⟩,⟨false,12495680⟩⟩,
        ⟨⟨true,1320613⟩,⟨true,1310998⟩⟩, ⟨⟨false,139396⟩,⟨false,141032⟩⟩,
        ⟨⟨true,15383⟩,⟨true,14675⟩⟩, ⟨⟨false,1394⟩,⟨false,1992⟩⟩, ⟨⟨true,484⟩,⟨false,104⟩⟩], [
        ⟨⟨false,13894110086304⟩,⟨false,13907657830970⟩⟩,
        ⟨⟨true,1209918528153⟩,⟨true,1207566064082⟩⟩,
        ⟨⟨false,115631253844⟩,⟨false,115952398447⟩⟩,
        ⟨⟨true,11464891356⟩,⟨true,11423696754⟩⟩, ⟨⟨false,1158831260⟩,⟨false,1163958512⟩⟩,
        ⟨⟨true,120125340⟩,⟨true,119497739⟩⟩, ⟨⟨false,12489754⟩,⟨false,12566130⟩⟩,
        ⟨⟨true,1328171⟩,⟨true,1318519⟩⟩, ⟨⟨false,140209⟩,⟨false,141847⟩⟩,
        ⟨⟨true,15475⟩,⟨true,14766⟩⟩, ⟨⟨false,1400⟩,⟨false,2001⟩⟩, ⟨⟨true,485⟩,⟨false,102⟩⟩,
        ⟨⟨true,186⟩,⟨false,396⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13906635438664⟩,⟨false,13920193406505⟩⟩, [
        ⟨⟨false,13848847130398⟩,⟨false,13862427003462⟩⟩,
        ⟨⟨true,1203400221276⟩,⟨true,1201049288790⟩⟩,
        ⟨⟨false,115105193200⟩,⟨false,115425686346⟩⟩,
        ⟨⟨true,11401642448⟩,⟨true,11360567766⟩⟩, ⟨⟨false,1152820365⟩,⟨false,1157929557⟩⟩,
        ⟨⟨true,119449396⟩,⟨true,118824251⟩⟩, ⟨⟨false,12420600⟩,⟨false,12496696⟩⟩,
        ⟨⟨true,1320572⟩,⟨true,1310909⟩⟩, ⟨⟨false,139380⟩,⟨false,141064⟩⟩,
        ⟨⟨true,15399⟩,⟨true,14643⟩⟩, ⟨⟨false,1378⟩,⟨false,2024⟩⟩, ⟨⟨true,500⟩,⟨false,136⟩⟩], [
        ⟨⟨false,13906635438664⟩,⟨false,13920193406505⟩⟩,
        ⟨⟨true,1209107166564⟩,⟨true,1206753271709⟩⟩,
        ⟨⟨false,115684039886⟩,⟨false,116005332837⟩⟩,
        ⟨⟨true,11461442099⟩,⟨true,11420234203⟩⟩, ⟨⟨false,1159057620⟩,⟨false,1164186004⟩⟩,
        ⟨⟨true,120110441⟩,⟨true,119482706⟩⟩, ⟨⟨false,12490717⟩,⟨false,12567148⟩⟩,
        ⟨⟨true,1328130⟩,⟨true,1318429⟩⟩, ⟨⟨false,140193⟩,⟨false,141879⟩⟩,
        ⟨⟨true,15491⟩,⟨true,14734⟩⟩, ⟨⟨false,1384⟩,⟨false,2033⟩⟩, ⟨⟨true,501⟩,⟨false,134⟩⟩,
        ⟨⟨true,202⟩,⟨false,428⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13913803567263⟩,⟨false,13927368648580⟩⟩, [
        ⟨⟨false,13855992354887⟩,⟨false,13869579361474⟩⟩,
        ⟨⟨true,1202829906057⟩,⟨true,1200477938408⟩⟩,
        ⟨⟨false,115150846164⟩,⟨false,115471461760⟩⟩,
        ⟨⟨true,11397977387⟩,⟨true,11356889526⟩⟩, ⟨⟨false,1153115450⟩,⟨false,1158225991⟩⟩,
        ⟨⟨true,119425589⟩,⟨true,118800270⟩⟩, ⟨⟨false,12422505⟩,⟨false,12498661⟩⟩,
        ⟨⟨true,1320440⟩,⟨true,1310728⟩⟩, ⟨⟨false,139368⟩,⟨false,141100⟩⟩,
        ⟨⟨true,15415⟩,⟨true,14611⟩⟩, ⟨⟨false,1362⟩,⟨false,2056⟩⟩, ⟨⟨true,516⟩,⟨false,168⟩⟩], [
        ⟨⟨false,13913803567263⟩,⟨false,13927368648580⟩⟩,
        ⟨⟨true,1208535012517⟩,⟨true,1206180082528⟩⟩,
        ⟨⟨false,115729840902⟩,⟨false,116051256443⟩⟩,
        ⟨⟨true,11457765082⟩,⟨true,11416543988⟩⟩, ⟨⟨false,1159353674⟩,⟨false,1164483410⟩⟩,
        ⟨⟨true,120086556⟩,⟨true,119458645⟩⟩, ⟨⟨false,12492630⟩,⟨false,12569119⟩⟩,
        ⟨⟨true,1327997⟩,⟨true,1318247⟩⟩, ⟨⟨false,140181⟩,⟨false,141915⟩⟩,
        ⟨⟨true,15507⟩,⟨true,14702⟩⟩, ⟨⟨false,1368⟩,⟨false,2065⟩⟩, ⟨⟨true,517⟩,⟨false,166⟩⟩,
        ⟨⟨true,218⟩,⟨false,460⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13917871005008⟩,⟨false,13931440857622⟩⟩, [
        ⟨⟨false,13860041437580⟩,⟨false,13873633224475⟩⟩,
        ⟨⟨true,1202445505009⟩,⟨true,1200092802883⟩⟩,
        ⟨⟨false,115187415099⟩,⟨false,115508127950⟩⟩,
        ⟨⟨true,11394491352⟩,⟨true,11353391373⟩⟩, ⟨⟨false,1153448450⟩,⟨false,1158560444⟩⟩,
        ⟨⟨true,119393733⟩,⟨true,118768207⟩⟩, ⟨⟨false,12425538⟩,⟨false,12501761⟩⟩,
        ⟨⟨true,1320170⟩,⟨true,1310408⟩⟩, ⟨⟨false,139373⟩,⟨false,141153⟩⟩,
        ⟨⟨true,15431⟩,⟨true,14579⟩⟩, ⟨⟨false,1346⟩,⟨false,2088⟩⟩, ⟨⟨true,532⟩,⟨false,200⟩⟩], [
        ⟨⟨false,13917871005008⟩,⟨false,13931440857622⟩⟩,
        ⟨⟨true,1208148861657⟩,⟨true,1205793196721⟩⟩,
        ⟨⟨false,115766576992⟩,⟨false,116088089970⟩⟩,
        ⟨⟨true,11454263046⟩,⟨true,11413029803⟩⟩, ⟨⟨false,1159688209⟩,⟨false,1164819402⟩⟩,
        ⟨⟨true,120054553⟩,⟨true,119426434⟩⟩, ⟨⟨false,12495678⟩,⟨false,12572233⟩⟩,
        ⟨⟨true,1327726⟩,⟨true,1317925⟩⟩, ⟨⟨false,140186⟩,⟨false,141968⟩⟩,
        ⟨⟨true,15523⟩,⟨true,14670⟩⟩, ⟨⟨false,1352⟩,⟨false,2097⟩⟩, ⟨⟨true,533⟩,⟨false,198⟩⟩,
        ⟨⟨true,234⟩,⟨false,492⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13920159422877⟩,⟨false,13933732383654⟩⟩, [
        ⟨⟨false,13862315978564⟩,⟨false,13875910875824⟩⟩,
        ⟨⟨true,1202195012938⟩,⟨true,1199841800887⟩⟩,
        ⟨⟨false,115215044379⟩,⟨false,115535832306⟩⟩,
        ⟨⟨true,11391439129⟩,⟨true,11350328644⟩⟩, ⟨⟨false,1153786142⟩,⟨false,1158899578⟩⟩,
        ⟨⟨true,119356331⟩,⟨true,118730576⟩⟩, ⟨⟨false,12429670⟩,⟨false,12505961⟩⟩,
        ⟨⟨true,1319733⟩,⟨true,1309920⟩⟩, ⟨⟨false,139400⟩,⟨false,141228⟩⟩,
        ⟨⟨true,15447⟩,⟨true,14547⟩⟩, ⟨⟨false,1330⟩,⟨false,2120⟩⟩, ⟨⟨true,548⟩,⟨false,232⟩⟩], [
        ⟨⟨false,13920159422877⟩,⟨false,13933732383654⟩⟩,
        ⟨⟨true,1207896836560⟩,⟨true,1205540660883⟩⟩,
        ⟨⟨false,115794375895⟩,⟨false,116115964160⟩⟩,
        ⟨⟨true,11451192029⟩,⟨true,11409948239⟩⟩, ⟨⟨false,1160027989⟩,⟨false,1165160627⟩⟩,
        ⟨⟨true,120016919⟩,⟨true,119388570⟩⟩, ⟨⟨false,12499832⟩,⟨false,12576461⟩⟩,
        ⟨⟨true,1327286⟩,⟨true,1317433⟩⟩, ⟨⟨false,140213⟩,⟨false,142043⟩⟩,
        ⟨⟨true,15539⟩,⟨true,14638⟩⟩, ⟨⟨false,1336⟩,⟨false,2129⟩⟩, ⟨⟨true,549⟩,⟨false,230⟩⟩,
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
        (hz : (⟨⟨false,353414451785⟩,⟨false,363231519890⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,353414451785⟩,⟨false,363231519890⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z74B0
