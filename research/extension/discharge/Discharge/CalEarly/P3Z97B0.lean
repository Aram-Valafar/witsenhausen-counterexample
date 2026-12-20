import Discharge.CalEarly.P3Z97D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P3Z97B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P3Z97D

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

private def midA : Iv := ⟨⟨false,22729743176364⟩,⟨false,22731782686456⟩⟩
private def halfA : Iv := ⟨⟨false,4016487130837⟩,⟨false,4016550528396⟩⟩
private def midB : Iv := ⟨⟨false,30759142767809⟩,⟨false,30760194221634⟩⟩
private def halfB : Iv := ⟨⟨false,4011861006782⟩,⟨false,4012912460607⟩⟩
private def midDiff : Iv := ⟨⟨true,8029399591447⟩,⟨true,8028411535176⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,4141865832826⟩,⟨true,4141807666118⟩⟩,
    ⟨⟨false,132068381148⟩,⟨false,132069310573⟩⟩, ⟨⟨false,1181746750⟩,⟨false,1181837680⟩⟩,
    ⟨⟨true,13611342⟩,⟨true,13611208⟩⟩, ⟨⟨true,1049748⟩,⟨true,1049656⟩⟩,
    ⟨⟨false,10877⟩,⟨false,10881⟩⟩, ⟨⟨false,1368⟩,⟨false,1372⟩⟩, ⟨⟨true,2⟩,⟨true,0⟩⟩,
    ⟨⟨true,4⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,4141810372795⟩,⟨false,4141863161882⟩⟩,
    ⟨⟨false,127286424969⟩,⟨false,127322455953⟩⟩, ⟨⟨false,1372249547⟩,⟨false,1372923082⟩⟩,
    ⟨⟨true,10915786⟩,⟨true,10902866⟩⟩, ⟨⟨true,1155245⟩,⟨true,1153949⟩⟩,
    ⟨⟨false,3791⟩,⟨false,3815⟩⟩, ⟨⟨false,1653⟩,⟨false,1662⟩⟩, ⟨⟨false,16⟩,⟨false,21⟩⟩,
    ⟨⟨true,5⟩,⟨true,2⟩⟩, ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1852382726126⟩,⟨false,1852993760933⟩⟩, [
        ⟨⟨false,1840751128721⟩,⟨false,1841368702847⟩⟩,
        ⟨⟨true,206539486727⟩,⟨true,206365667755⟩⟩,
        ⟨⟨false,23167376138⟩,⟨false,23198865077⟩⟩, ⟨⟨true,2609316619⟩,⟨true,2604403849⟩⟩,
        ⟨⟨false,293174367⟩,⟨false,293884987⟩⟩, ⟨⟨true,33144541⟩,⟨true,33046313⟩⟩,
        ⟨⟨false,3729841⟩,⟨false,3743040⟩⟩, ⟨⟨true,423272⟩,⟨true,421508⟩⟩,
        ⟨⟨false,47683⟩,⟨false,47942⟩⟩, ⟨⟨true,5456⟩,⟨true,5382⟩⟩,
        ⟨⟨false,587⟩,⟨false,642⟩⟩, ⟨⟨true,95⟩,⟨true,45⟩⟩], [
        ⟨⟨false,1852382726126⟩,⟨false,1852993760933⟩⟩,
        ⟨⟨true,207847039416⟩,⟨true,207673265792⟩⟩,
        ⟨⟨false,23314571929⟩,⟨false,23346134889⟩⟩, ⟨⟨true,2625925950⟩,⟨true,2620995744⟩⟩,
        ⟨⟨false,295047070⟩,⟨false,295760702⟩⟩, ⟨⟨true,33356644⟩,⟨true,33257955⟩⟩,
        ⟨⟨false,3753791⟩,⟨false,3767057⟩⟩, ⟨⟨true,425995⟩,⟨true,424223⟩⟩,
        ⟨⟨false,47991⟩,⟨false,48247⟩⟩, ⟨⟨true,5492⟩,⟨true,5416⟩⟩,
        ⟨⟨false,593⟩,⟨false,647⟩⟩, ⟨⟨true,95⟩,⟨true,46⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,3198860780757⟩,⟨false,3199864707179⟩⟩, [
        ⟨⟨false,3180814309192⟩,⟨false,3181829435573⟩⟩,
        ⟨⟨true,337425853168⟩,⟨true,337137164894⟩⟩,
        ⟨⟨false,35952241087⟩,⟨false,36002566445⟩⟩, ⟨⟨true,3864101379⟩,⟨true,3856582024⟩⟩,
        ⟨⟨false,416035107⟩,⟨false,417077899⟩⟩, ⟨⟨true,45260955⟩,⟨true,45122375⟩⟩,
        ⟨⟨false,4918852⟩,⟨false,4936823⟩⟩, ⟨⟨true,541109⟩,⟨true,538764⟩⟩,
        ⟨⟨false,59249⟩,⟨false,59610⟩⟩, ⟨⟨true,6633⟩,⟨true,6505⟩⟩,
        ⟨⟨false,676⟩,⟨false,781⟩⟩, ⟨⟨true,131⟩,⟨true,32⟩⟩], [
        ⟨⟨false,3198860780757⟩,⟨false,3199864707179⟩⟩,
        ⟨⟨true,339361623940⟩,⟨true,339073054711⟩⟩,
        ⟨⟨false,36161083847⟩,⟨false,36211514362⟩⟩, ⟨⟨true,3886776997⟩,⟨true,3879233291⟩⟩,
        ⟨⟨false,418504428⟩,⟨false,419551302⟩⟩, ⟨⟨true,45532044⟩,⟨true,45392862⟩⟩,
        ⟨⟨false,4948615⟩,⟨false,4966674⟩⟩, ⟨⟨true,544406⟩,⟨true,542053⟩⟩,
        ⟨⟨false,59612⟩,⟨false,59973⟩⟩, ⟨⟨true,6675⟩,⟨true,6542⟩⟩,
        ⟨⟨false,682⟩,⟨false,787⟩⟩, ⟨⟨true,131⟩,⟨true,34⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,4169478439638⟩,⟨false,4170728676972⟩⟩, [
        ⟨⟨false,4148082146522⟩,⟨false,4149346716152⟩⟩,
        ⟨⟨true,417777418446⟩,⟨true,417413146300⟩⟩,
        ⟨⟨false,42631586062⟩,⟨false,42692886338⟩⟩, ⟨⟨true,4422573289⟩,⟨true,4413737480⟩⟩,
        ⟨⟨false,462625346⟩,⟨false,463812630⟩⟩, ⟨⟨true,49181468⟩,⟨true,49027790⟩⟩,
        ⟨⟨false,5246987⟩,⟨false,5266514⟩⟩, ⟨⟨true,568911⟩,⟨true,566388⟩⟩,
        ⟨⟨false,61557⟩,⟨false,61983⟩⟩, ⟨⟨true,6857⟩,⟨true,6677⟩⟩,
        ⟨⟨false,669⟩,⟨false,822⟩⟩, ⟨⟨true,163⟩,⟨true,16⟩⟩], [
        ⟨⟨false,4169478439638⟩,⟨false,4170728676972⟩⟩,
        ⟨⟨true,419992555809⟩,⟨true,419628462290⟩⟩,
        ⟨⟨false,42863795055⟩,⟨false,42925212788⟩⟩, ⟨⟨true,4447210107⟩,⟨true,4438347439⟩⟩,
        ⟨⟨false,465259244⟩,⟨false,466450949⟩⟩, ⟨⟨true,49466456⟩,⟨true,49312138⟩⟩,
        ⟨⟨false,5277919⟩,⟨false,5297537⟩⟩, ⟨⟨true,572309⟩,⟨true,569773⟩⟩,
        ⟨⟨false,61929⟩,⟨false,62352⟩⟩, ⟨⟨true,6901⟩,⟨true,6716⟩⟩,
        ⟨⟨false,675⟩,⟨false,828⟩⟩, ⟨⟨true,163⟩,⟨true,18⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,4863347381183⟩,⟨false,4864747348016⟩⟩, [
        ⟨⟨false,4840324472096⟩,⟨false,4841740749878⟩⟩,
        ⟨⟨true,465127359781⟩,⟨true,464713435135⟩⟩,
        ⟨⟨false,45875879780⟩,⟨false,45943363078⟩⟩, ⟨⟨true,4646551238⟩,⟨true,4637092762⟩⟩,
        ⟨⟨false,478058484⟩,⟨false,479302833⟩⟩, ⟨⟨true,50256607⟩,⟨true,50097944⟩⟩,
        ⟨⟨false,5321432⟩,⟨false,5341411⟩⟩, ⟨⟨true,574166⟩,⟨true,571566⟩⟩,
        ⟨⟨false,61898⟩,⟨false,62375⟩⟩, ⟨⟨true,6906⟩,⟨true,6678⟩⟩,
        ⟨⟨false,653⟩,⟨false,854⟩⟩, ⟨⟨true,195⟩,⟨true,0⟩⟩], [
        ⟨⟨false,4863347381183⟩,⟨false,4864747348016⟩⟩,
        ⟨⟨true,467454446110⟩,⟨true,467040736987⟩⟩,
        ⟨⟨false,46115826686⟩,⟨false,46183431945⟩⟩, ⟨⟨true,4671725439⟩,⟨true,4662239290⟩⟩,
        ⟨⟨false,480729719⟩,⟨false,481978581⟩⟩, ⟨⟨true,50544208⟩,⟨true,50384900⟩⟩,
        ⟨⟨false,5352547⟩,⟨false,5372618⟩⟩, ⟨⟨true,577576⟩,⟨true,574963⟩⟩,
        ⟨⟨false,62271⟩,⟨false,62744⟩⟩, ⟨⟨true,6950⟩,⟨true,6717⟩⟩,
        ⟨⟨false,659⟩,⟨false,860⟩⟩, ⟨⟨true,195⟩,⟨true,2⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,5355258975225⟩,⟨false,5356746432807⟩⟩, [
        ⟨⟨false,5331524225241⟩,⟨false,5333029151819⟩⟩,
        ⟨⟨true,491486432389⟩,⟨true,491039873464⟩⟩,
        ⟨⟨false,47295690136⟩,⟨false,47366492478⟩⟩, ⟨⟨true,4723855452⟩,⟨true,4714129247⟩⟩,
        ⟨⟨false,482262816⟩,⟨false,483526759⟩⟩, ⟨⟨true,50488725⟩,⟨true,50328671⟩⟩,
        ⟨⟨false,5334146⟩,⟨false,5354250⟩⟩, ⟨⟨true,574900⟩,⟨true,572248⟩⟩,
        ⟨⟨false,61913⟩,⟨false,62438⟩⟩, ⟨⟨true,6938⟩,⟨true,6662⟩⟩,
        ⟨⟨false,637⟩,⟨false,886⟩⟩, ⟨⟨true,227⟩,⟨false,16⟩⟩], [
        ⟨⟨false,5355258975225⟩,⟨false,5356746432807⟩⟩,
        ⟨⟨true,493852123581⟩,⟨true,493405798600⟩⟩,
        ⟨⟨false,47537744950⟩,⟨false,47608670753⟩⟩, ⟨⟨true,4749145567⟩,⟨true,4739391465⟩⟩,
        ⟨⟨false,484940436⟩,⟨false,486208910⟩⟩, ⟨⟨true,50776683⟩,⟨true,50615982⟩⟩,
        ⟨⟨false,5365281⟩,⟨false,5385477⟩⟩, ⟨⟨true,578313⟩,⟨true,575645⟩⟩,
        ⟨⟨false,62286⟩,⟨false,62807⟩⟩, ⟨⟨true,6982⟩,⟨true,6701⟩⟩,
        ⟨⟨false,643⟩,⟨false,892⟩⟩, ⟨⟨true,227⟩,⟨false,14⟩⟩, ⟨⟨true,80⟩,⟨false,161⟩⟩,
        ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,5701100405670⟩,⟨false,5702636272445⟩⟩, [
        ⟨⟨false,5677101660160⟩,⟨false,5678655604155⟩⟩,
        ⟨⟨true,504914360538⟩,⟨true,504446280371⟩⟩,
        ⟨⟨false,47822037863⟩,⟨false,47894489661⟩⟩, ⟨⟨true,4744855565⟩,⟨true,4735030520⟩⟩,
        ⟨⟨false,483101707⟩,⟨false,484371039⟩⟩, ⟨⟨true,50523024⟩,⟨true,50362663⟩⟩,
        ⟨⟨false,5335513⟩,⟨false,5355677⟩⟩, ⟨⟨true,574983⟩,⟨true,572281⟩⟩,
        ⟨⟨false,61897⟩,⟨false,62470⟩⟩, ⟨⟨true,6970⟩,⟨true,6646⟩⟩,
        ⟨⟨false,621⟩,⟨false,918⟩⟩, ⟨⟨true,259⟩,⟨false,32⟩⟩], [
        ⟨⟨false,5701100405670⟩,⟨false,5702636272445⟩⟩,
        ⟨⟨true,507290527812⟩,⟨true,506822688618⟩⟩,
        ⟨⟨false,48064513432⟩,⟨false,48137089115⟩⟩, ⟨⟨true,4770162781⟩,⟨true,4760309793⟩⟩,
        ⟨⟨false,485780022⟩,⟨false,487053888⟩⟩, ⟨⟨true,50811011⟩,⟨true,50650003⟩⟩,
        ⟨⟨false,5366651⟩,⟨false,5386905⟩⟩, ⟨⟨true,578396⟩,⟨true,575678⟩⟩,
        ⟨⟨false,62270⟩,⟨false,62839⟩⟩, ⟨⟨true,7014⟩,⟨true,6685⟩⟩,
        ⟨⟨false,627⟩,⟨false,924⟩⟩, ⟨⟨true,259⟩,⟨false,30⟩⟩, ⟨⟨true,96⟩,⟨false,193⟩⟩,
        ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,5942228230175⟩,⟨false,5943788725432⟩⟩, [
        ⟨⟨false,5918157980232⟩,⟨false,5919736815533⟩⟩,
        ⟨⟨true,510695578561⟩,⟨true,510213216337⟩⟩,
        ⟨⟨false,47964407015⟩,⟨false,48037565386⟩⟩, ⟨⟨true,4748497123⟩,⟨true,4738644710⟩⟩,
        ⟨⟨false,483195685⟩,⟨false,484466019⟩⟩, ⟨⟨true,50525571⟩,⟨true,50365138⟩⟩,
        ⟨⟨false,5335556⟩,⟨false,5355769⟩⟩, ⟨⟨true,575015⟩,⟨true,572265⟩⟩,
        ⟨⟨false,61881⟩,⟨false,62502⟩⟩, ⟨⟨true,7002⟩,⟨true,6630⟩⟩,
        ⟨⟨false,605⟩,⟨false,950⟩⟩, ⟨⟨true,291⟩,⟨false,48⟩⟩], [
        ⟨⟨false,5942228230175⟩,⟨false,5943788725432⟩⟩,
        ⟨⟨true,513073559260⟩,⟨true,512591439644⟩⟩,
        ⟨⟨false,48206929785⟩,⟨false,48280212134⟩⟩, ⟨⟨true,4773805599⟩,⟨true,4763925235⟩⟩,
        ⟨⟨false,485874032⟩,⟨false,487148901⟩⟩, ⟨⟨true,50813559⟩,⟨true,50652479⟩⟩,
        ⟨⟨false,5366694⟩,⟨false,5386997⟩⟩, ⟨⟨true,578428⟩,⟨true,575662⟩⟩,
        ⟨⟨false,62254⟩,⟨false,62871⟩⟩, ⟨⟨true,7046⟩,⟨true,6669⟩⟩,
        ⟨⟨false,611⟩,⟨false,956⟩⟩, ⟨⟨true,291⟩,⟨false,46⟩⟩, ⟨⟨true,112⟩,⟨false,225⟩⟩,
        ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,6108952177931⟩,⟨false,6110523401781⟩⟩, [
        ⟨⟨false,6084873581973⟩,⟨false,6086463208104⟩⟩,
        ⟨⟨true,512203053864⟩,⟨true,511711129081⟩⟩,
        ⟨⟨false,47980937658⟩,⟨false,48054293040⟩⟩, ⟨⟨true,4748702672⟩,⟨true,4738846661⟩⟩,
        ⟨⟨false,483198281⟩,⟨false,484468715⟩⟩, ⟨⟨true,50525634⟩,⟨true,50365153⟩⟩,
        ⟨⟨false,5335540⟩,⟨false,5355801⟩⟩, ⟨⟨true,575047⟩,⟨true,572249⟩⟩,
        ⟨⟨false,61865⟩,⟨false,62534⟩⟩, ⟨⟨true,7034⟩,⟨true,6614⟩⟩,
        ⟨⟨false,589⟩,⟨false,982⟩⟩, ⟨⟨true,323⟩,⟨false,64⟩⟩], [
        ⟨⟨false,6108952177931⟩,⟨false,6110523401781⟩⟩,
        ⟨⟨true,514581136426⟩,⟨true,514089454280⟩⟩,
        ⟨⟨false,48223461745⟩,⟨false,48296941116⟩⟩, ⟨⟨true,4774011165⟩,⟨true,4764127203⟩⟩,
        ⟨⟨false,485876629⟩,⟨false,487151598⟩⟩, ⟨⟨true,50813622⟩,⟨true,50652494⟩⟩,
        ⟨⟨false,5366678⟩,⟨false,5387029⟩⟩, ⟨⟨true,578460⟩,⟨true,575646⟩⟩,
        ⟨⟨false,62238⟩,⟨false,62903⟩⟩, ⟨⟨true,7078⟩,⟨true,6653⟩⟩,
        ⟨⟨false,595⟩,⟨false,988⟩⟩, ⟨⟨true,323⟩,⟨false,62⟩⟩, ⟨⟨true,128⟩,⟨false,257⟩⟩,
        ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 ((grid.drop 112).take 17) = accA112 := by
    decide +kernel

private def accA128 : BandAcc :=
    ⟨true, ⟨⟨false,6223271825089⟩,⟨false,6224850362750⟩⟩, [
        ⟨⟨false,6199190093468⟩,⟨false,6200787064658⟩⟩,
        ⟨⟨true,511521157163⟩,⟨true,511022748108⟩⟩,
        ⟨⟨false,47987134218⟩,⟨false,48060576328⟩⟩, ⟨⟨true,4748639112⟩,⟨true,4738781793⟩⟩,
        ⟨⟨false,483198962⟩,⟨false,484469455⟩⟩, ⟨⟨true,50525647⟩,⟨true,50365118⟩⟩,
        ⟨⟨false,5335524⟩,⟨false,5355833⟩⟩, ⟨⟨true,575064⟩,⟨true,572218⟩⟩,
        ⟨⟨false,61849⟩,⟨false,62566⟩⟩, ⟨⟨true,7051⟩,⟨true,6583⟩⟩,
        ⟨⟨false,573⟩,⟨false,1014⟩⟩, ⟨⟨true,340⟩,⟨false,95⟩⟩], [
        ⟨⟨false,6223271825089⟩,⟨false,6224850362750⟩⟩,
        ⟨⟨true,513899207470⟩,⟨true,513401041348⟩⟩,
        ⟨⟨false,48229658659⟩,⟨false,48303224759⟩⟩, ⟨⟨true,4773947600⟩,⟨true,4764062331⟩⟩,
        ⟨⟨false,485877310⟩,⟨false,487152338⟩⟩, ⟨⟨true,50813635⟩,⟨true,50652459⟩⟩,
        ⟨⟨false,5366662⟩,⟨false,5387061⟩⟩, ⟨⟨true,578477⟩,⟨true,575615⟩⟩,
        ⟨⟨false,62222⟩,⟨false,62935⟩⟩, ⟨⟨true,7095⟩,⟨true,6622⟩⟩,
        ⟨⟨false,579⟩,⟨false,1020⟩⟩, ⟨⟨true,340⟩,⟨false,93⟩⟩, ⟨⟨true,144⟩,⟨false,289⟩⟩,
        ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepA128 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA112 ((grid.drop 128).take 17) = accA128 := by
    decide +kernel

private def accA144 : BandAcc :=
    ⟨true, ⟨⟨false,6301006516220⟩,⟨false,6302593307821⟩⟩, [
        ⟨⟨false,6276906761409⟩,⟨false,6278512072451⟩⟩,
        ⟨⟨true,509886074281⟩,⟨true,509383206721⟩⟩,
        ⟨⟨false,48023000425⟩,⟨false,48096621400⟩⟩, ⟨⟨true,4747822248⟩,⟨true,4737958701⟩⟩,
        ⟨⟨false,483218178⟩,⟨false,484488892⟩⟩, ⟨⟨true,50525205⟩,⟨true,50364625⟩⟩,
        ⟨⟨false,5335514⟩,⟨false,5355871⟩⟩, ⟨⟨true,575080⟩,⟨true,572186⟩⟩,
        ⟨⟨false,61833⟩,⟨false,62598⟩⟩, ⟨⟨true,7067⟩,⟨true,6551⟩⟩,
        ⟨⟨false,557⟩,⟨false,1046⟩⟩, ⟨⟨true,356⟩,⟨false,127⟩⟩], [
        ⟨⟨false,6301006516220⟩,⟨false,6302593307821⟩⟩,
        ⟨⟨true,512263713979⟩,⟨true,511761090478⟩⟩,
        ⟨⟨false,48265534536⟩,⟨false,48339279490⟩⟩, ⟨⟨true,4773130499⟩,⟨true,4763239003⟩⟩,
        ⟨⟨false,485896532⟩,⟨false,487171784⟩⟩, ⟨⟨true,50813193⟩,⟨true,50651966⟩⟩,
        ⟨⟨false,5366652⟩,⟨false,5387099⟩⟩, ⟨⟨true,578493⟩,⟨true,575583⟩⟩,
        ⟨⟨false,62206⟩,⟨false,62967⟩⟩, ⟨⟨true,7111⟩,⟨true,6590⟩⟩,
        ⟨⟨false,563⟩,⟨false,1052⟩⟩, ⟨⟨true,356⟩,⟨false,125⟩⟩, ⟨⟨true,160⟩,⟨false,321⟩⟩,
        ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepA144 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA128 ((grid.drop 144).take 17) = accA144 := by
    decide +kernel

private def accA160 : BandAcc :=
    ⟨true, ⟨⟨false,6353425568849⟩,⟨false,6355020154998⟩⟩, [
        ⟨⟨false,6329290916870⟩,⟨false,6330904122009⟩⟩,
        ⟨⟨true,507990839321⟩,⟨true,507484871077⟩⟩,
        ⟨⟨false,48092563989⟩,⟨false,48166398428⟩⟩, ⟨⟨true,4745232943⟩,⟨true,4735357738⟩⟩,
        ⟨⟨false,483315837⟩,⟨false,484587178⟩⟩, ⟨⟨true,50521498⟩,⟨true,50360841⟩⟩,
        ⟨⟨false,5335635⟩,⟨false,5356040⟩⟩, ⟨⟨true,575096⟩,⟨true,572154⟩⟩,
        ⟨⟨false,61817⟩,⟨false,62630⟩⟩, ⟨⟨true,7083⟩,⟨true,6519⟩⟩,
        ⟨⟨false,541⟩,⟨false,1078⟩⟩, ⟨⟨true,372⟩,⟨false,159⟩⟩], [
        ⟨⟨false,6353425568849⟩,⟨false,6355020154998⟩⟩,
        ⟨⟨true,510367180075⟩,⟨true,509861457713⟩⟩,
        ⟨⟨false,48335147111⟩,⟨false,48409105518⟩⟩, ⟨⟨true,4770539319⟩,⟨true,4760636164⟩⟩,
        ⟨⟨false,485994260⟩,⟨false,487270143⟩⟩, ⟨⟨true,50809481⟩,⟨true,50648181⟩⟩,
        ⟨⟨false,5366773⟩,⟨false,5387268⟩⟩, ⟨⟨true,578509⟩,⟨true,575551⟩⟩,
        ⟨⟨false,62190⟩,⟨false,62999⟩⟩, ⟨⟨true,7127⟩,⟨true,6558⟩⟩,
        ⟨⟨false,547⟩,⟨false,1084⟩⟩, ⟨⟨true,372⟩,⟨false,157⟩⟩, ⟨⟨true,176⟩,⟨false,353⟩⟩,
        ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepA160 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA144 ((grid.drop 160).take 17) = accA160 := by
    decide +kernel

private def accA176 : BandAcc :=
    ⟨true, ⟨⟨false,6388480066323⟩,⟨false,6390081366276⟩⟩, [
        ⟨⟨false,6364298730729⟩,⟨false,6365918741504⟩⟩,
        ⟨⟨true,506191931747⟩,⟨true,505683785750⟩⟩,
        ⟨⟨false,48185670319⟩,⟨false,48259715195⟩⟩, ⟨⟨true,4740379317⟩,⟨true,4730488327⟩⟩,
        ⟨⟨false,483570617⟩,⟨false,484843082⟩⟩, ⟨⟨true,50508052⟩,⟨true,50347279⟩⟩,
        ⟨⟨false,5336329⟩,⟨false,5356785⟩⟩, ⟨⟨true,575081⟩,⟨true,572091⟩⟩,
        ⟨⟨false,61801⟩,⟨false,62662⟩⟩, ⟨⟨true,7099⟩,⟨true,6487⟩⟩,
        ⟨⟨false,525⟩,⟨false,1110⟩⟩, ⟨⟨true,388⟩,⟨false,191⟩⟩], [
        ⟨⟨false,6388480066323⟩,⟨false,6390081366276⟩⟩,
        ⟨⟨true,508565838988⟩,⟨true,508057941007⟩⟩,
        ⟨⟨false,48428381203⟩,⟨false,48502550049⟩⟩, ⟨⟨true,4765678941⟩,⟨true,4755759993⟩⟩,
        ⟨⟨false,486249400⟩,⟨false,487526407⟩⟩, ⟨⟨true,50796018⟩,⟨true,50634598⟩⟩,
        ⟨⟨false,5367468⟩,⟨false,5388014⟩⟩, ⟨⟨true,578494⟩,⟨true,575488⟩⟩,
        ⟨⟨false,62174⟩,⟨false,63031⟩⟩, ⟨⟨true,7143⟩,⟨true,6526⟩⟩,
        ⟨⟨false,531⟩,⟨false,1116⟩⟩, ⟨⟨true,388⟩,⟨false,189⟩⟩, ⟨⟨true,192⟩,⟨false,385⟩⟩,
        ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepA176 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA160 ((grid.drop 176).take 17) = accA176 := by
    decide +kernel

private def accA192 : BandAcc :=
    ⟨true, ⟨⟨false,6411727692331⟩,⟨false,6413334447680⟩⟩, [
        ⟨⟨false,6387494459566⟩,⟨false,6389120000939⟩⟩,
        ⟨⟨true,504645766175⟩,⟨true,504136079162⟩⟩,
        ⟨⟨false,48289177371⟩,⟨false,48363410919⟩⟩, ⟨⟨true,4733420017⟩,⟨true,4723510827⟩⟩,
        ⟨⟨false,484040518⟩,⟨false,485314610⟩⟩, ⟨⟨true,50476210⟩,⟨true,50315257⟩⟩,
        ⟨⟨false,5338474⟩,⟨false,5358992⟩⟩, ⟨⟨true,574958⟩,⟨true,571919⟩⟩,
        ⟨⟨false,61787⟩,⟨false,62696⟩⟩, ⟨⟨true,7115⟩,⟨true,6455⟩⟩,
        ⟨⟨false,509⟩,⟨false,1142⟩⟩, ⟨⟨true,404⟩,⟨false,223⟩⟩], [
        ⟨⟨false,6411727692331⟩,⟨false,6413334447680⟩⟩,
        ⟨⟨true,507016184203⟩,⟨true,506506747247⟩⟩,
        ⟨⟨false,48532123867⟩,⟨false,48606481424⟩⟩, ⟨⟨true,4758703663⟩,⟨true,4748766502⟩⟩,
        ⟨⟨false,486720390⟩,⟨false,487999027⟩⟩, ⟨⟨true,50764102⟩,⟨true,50602501⟩⟩,
        ⟨⟨false,5369617⟩,⟨false,5390224⟩⟩, ⟨⟨true,578371⟩,⟨true,575314⟩⟩,
        ⟨⟨false,62160⟩,⟨false,63065⟩⟩, ⟨⟨true,7159⟩,⟨true,6494⟩⟩,
        ⟨⟨false,515⟩,⟨false,1148⟩⟩, ⟨⟨true,404⟩,⟨false,221⟩⟩, ⟨⟨true,208⟩,⟨false,417⟩⟩,
        ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepA192 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA176 ((grid.drop 192).take 17) = accA192 := by
    decide +kernel

private def accA208 : BandAcc :=
    ⟨true, ⟨⟨false,6427017209146⟩,⟨false,6428628216772⟩⟩, [
        ⟨⟨false,6402732452733⟩,⟨false,6404362303134⟩⟩,
        ⟨⟨true,503396360595⟩,⟨true,502885567080⟩⟩,
        ⟨⟨false,48391912303⟩,⟨false,48466305864⟩⟩, ⟨⟨true,4724947956⟩,⟨true,4715019995⟩⟩,
        ⟨⟨false,484741175⟩,⟨false,486017288⟩⟩, ⟨⟨true,50418118⟩,⟨true,50256918⟩⟩,
        ⟨⟨false,5343284⟩,⟨false,5363869⟩⟩, ⟨⟨true,574580⟩,⟨true,571490⟩⟩,
        ⟨⟨false,61797⟩,⟨false,62754⟩⟩, ⟨⟨true,7131⟩,⟨true,6423⟩⟩,
        ⟨⟨false,493⟩,⟨false,1174⟩⟩, ⟨⟨true,420⟩,⟨false,255⟩⟩], [
        ⟨⟨false,6427017209146⟩,⟨false,6428628216772⟩⟩,
        ⟨⟨true,505762529660⟩,⟨true,505251988117⟩⟩,
        ⟨⟨false,48635210199⟩,⟨false,48709727852⟩⟩, ⟨⟨true,4750202456⟩,⟨true,4740246501⟩⟩,
        ⟨⟨false,487423468⟩,⟨false,488704132⟩⟩, ⟨⟨true,50705810⟩,⟨true,50543959⟩⟩,
        ⟨⟨false,5374445⟩,⟨false,5395117⟩⟩, ⟨⟨true,577990⟩,⟨true,574884⟩⟩,
        ⟨⟨false,62170⟩,⟨false,63123⟩⟩, ⟨⟨true,7175⟩,⟨true,6462⟩⟩,
        ⟨⟨false,499⟩,⟨false,1180⟩⟩, ⟨⟨true,420⟩,⟨false,253⟩⟩, ⟨⟨true,224⟩,⟨false,449⟩⟩,
        ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepA208 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA192 ((grid.drop 208).take 17) = accA208 := by
    decide +kernel

private def accA224 : BandAcc :=
    ⟨true, ⟨⟨false,6436989368192⟩,⟨false,6438603585674⟩⟩, [
        ⟨⟨false,6412657280823⟩,⟨false,6414290381186⟩⟩,
        ⟨⟨true,502429770077⟩,⟨true,501918169287⟩⟩,
        ⟨⟨false,48486242079⟩,⟨false,48560766454⟩⟩, ⟨⟨true,4715723321⟩,⟨true,4705777360⟩⟩,
        ⟨⟨false,485645126⟩,⟨false,486923515⟩⟩, ⟨⟨true,50329376⟩,⟨true,50167860⟩⟩,
        ⟨⟨false,5351993⟩,⟨false,5372659⟩⟩, ⟨⟨true,573745⟩,⟨true,570601⟩⟩,
        ⟨⟨false,61858⟩,⟨false,62863⟩⟩, ⟨⟨true,7147⟩,⟨true,6391⟩⟩,
        ⟨⟨false,477⟩,⟨false,1206⟩⟩, ⟨⟨true,436⟩,⟨false,287⟩⟩], [
        ⟨⟨false,6436989368192⟩,⟨false,6438603585674⟩⟩,
        ⟨⟨true,504791310482⟩,⟨true,504279963091⟩⟩,
        ⟨⟨false,48729993555⟩,⟨false,48804642144⟩⟩, ⟨⟨true,4740933283⟩,⟨true,4730959289⟩⟩,
        ⟨⟨false,488331802⟩,⟨false,489614744⟩⟩, ⟨⟨true,50616637⟩,⟨true,50454469⟩⟩,
        ⟨⟨false,5383197⟩,⟨false,5403948⟩⟩, ⟨⟨true,577149⟩,⟨true,573990⟩⟩,
        ⟨⟨false,62231⟩,⟨false,63232⟩⟩, ⟨⟨true,7191⟩,⟨true,6430⟩⟩,
        ⟨⟨false,483⟩,⟨false,1212⟩⟩, ⟨⟨true,436⟩,⟨false,285⟩⟩, ⟨⟨true,240⟩,⟨false,481⟩⟩,
        ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepA224 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA208 ((grid.drop 224).take 17) = accA224 := by
    decide +kernel

private def accA240 : BandAcc :=
    ⟨true, ⟨⟨false,6443439445441⟩,⟨false,6445056023388⟩⟩, [
        ⟨⟨false,6419066312890⟩,⟨false,6420701800362⟩⟩,
        ⟨⟨true,501706496931⟩,⟨true,501194309546⟩⟩,
        ⟨⟨false,48567990640⟩,⟨false,48642619047⟩⟩, ⟨⟨true,4706469426⟩,⟨true,4696507115⟩⟩,
        ⟨⟨false,486694278⟩,⟨false,487975063⟩⟩, ⟨⟨true,50210263⟩,⟨true,50048377⟩⟩,
        ⟨⟨false,5365518⟩,⟨false,5386274⟩⟩, ⟨⟨true,572226⟩,⟨true,569029⟩⟩,
        ⟨⟨false,62011⟩,⟨false,63065⟩⟩, ⟨⟨true,7151⟩,⟨true,6347⟩⟩,
        ⟨⟨false,461⟩,⟨false,1238⟩⟩, ⟨⟨true,452⟩,⟨false,319⟩⟩], [
        ⟨⟨false,6443439445441⟩,⟨false,6445056023388⟩⟩,
        ⟨⟨true,504063390925⟩,⟨true,503551457809⟩⟩,
        ⟨⟨false,48812268905⟩,⟨false,48887021696⟩⟩, ⟨⟨true,4731619567⟩,⟨true,4721629177⟩⟩,
        ⟨⟨false,489387754⟩,⟨false,490673100⟩⟩, ⟨⟨true,50496750⟩,⟨true,50334213⟩⟩,
        ⟨⟨false,5396811⟩,⟨false,5417652⟩⟩, ⟨⟨true,575619⟩,⟨true,572407⟩⟩,
        ⟨⟨false,62385⟩,⟨false,63434⟩⟩, ⟨⟨true,7195⟩,⟨true,6386⟩⟩,
        ⟨⟨false,467⟩,⟨false,1244⟩⟩, ⟨⟨true,452⟩,⟨false,317⟩⟩, ⟨⟨true,256⟩,⟨false,513⟩⟩,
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
    ⟨true, ⟨⟨false,5038425379374⟩,⟨false,5044492249969⟩⟩, [
        ⟨⟨false,5008996675657⟩,⟨false,5015068670035⟩⟩,
        ⟨⟨true,542483553458⟩,⟨true,541407741252⟩⟩,
        ⟨⟨false,58598088113⟩,⟨false,58760552252⟩⟩, ⟨⟨true,6373368255⟩,⟨true,6350704498⟩⟩,
        ⟨⟨false,689180830⟩,⟨false,692196519⟩⟩, ⟨⟨true,75276555⟩,⟨true,74887574⟩⟩,
        ⟨⟨false,8147843⟩,⟨false,8196956⟩⟩, ⟨⟨true,893727⟩,⟨true,887600⟩⟩,
        ⟨⟨false,96795⟩,⟨false,97582⟩⟩, ⟨⟨true,10688⟩,⟨true,10548⟩⟩,
        ⟨⟨false,1129⟩,⟨false,1193⟩⟩, ⟨⟨true,152⟩,⟨true,101⟩⟩], [
        ⟨⟨false,5038425379374⟩,⟨false,5044492249969⟩⟩,
        ⟨⟨true,545674960369⟩,⟨true,544597169566⟩⟩,
        ⟨⟨false,58944208685⟩,⟨false,59107166179⟩⟩, ⟨⟨true,6411062895⟩,⟨true,6388314850⟩⟩,
        ⟨⟨false,693272910⟩,⟨false,696301158⟩⟩, ⟨⟨true,75724083⟩,⟨true,75333368⟩⟩,
        ⟨⟨false,8196466⟩,⟨false,8245810⟩⟩, ⟨⟨true,899067⟩,⟨true,892910⟩⟩,
        ⟨⟨false,97375⟩,⟨false,98167⟩⟩, ⟨⟨true,10750⟩,⟨true,10613⟩⟩,
        ⟨⟨false,1140⟩,⟨false,1198⟩⟩, ⟨⟨true,154⟩,⟨true,103⟩⟩, ⟨⟨true,12⟩,⟨false,40⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,8245275349159⟩,⟨false,8254726493288⟩⟩, [
        ⟨⟨false,8201607098640⟩,⟨false,8211069493999⟩⟩,
        ⟨⟨true,843742839859⟩,⟨true,842093989769⟩⟩,
        ⟨⟨false,86968165986⟩,⟨false,87209026547⟩⟩, ⟨⟨true,9064611824⟩,⟨true,9032201170⟩⟩,
        ⟨⟨false,943075002⟩,⟨false,947238441⟩⟩, ⟨⟨true,99488107⟩,⟨true,98968560⟩⟩,
        ⟨⟨false,10435686⟩,⟨false,10499324⟩⟩, ⟨⟨true,1113046⟩,⟨true,1105306⟩⟩,
        ⟨⟨false,117529⟩,⟨false,118522⟩⟩, ⟨⟨true,12712⟩,⟨true,12502⟩⟩,
        ⟨⟨false,1292⟩,⟨false,1410⟩⟩, ⟨⟨true,196⟩,⟨true,94⟩⟩], [
        ⟨⟨false,8245275349159⟩,⟨false,8254726493288⟩⟩,
        ⟨⟨true,848280748632⟩,⟨true,846629328173⟩⟩,
        ⟨⟨false,87441723317⟩,⟨false,87683245881⟩⟩, ⟨⟨true,9114420344⟩,⟨true,9081898560⟩⟩,
        ⟨⟨false,948315441⟩,⟨false,952495035⟩⟩, ⟨⟨true,100045359⟩,⟨true,99523641⟩⟩,
        ⟨⟨false,10494722⟩,⟨false,10558649⟩⟩, ⟨⟨true,1119387⟩,⟨true,1111608⟩⟩,
        ⟨⟨false,118205⟩,⟨false,119203⟩⟩, ⟨⟨true,12780⟩,⟨true,12579⟩⟩,
        ⟨⟨false,1304⟩,⟨false,1415⟩⟩, ⟨⟨true,198⟩,⟨true,96⟩⟩, ⟨⟨true,28⟩,⟨false,72⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,10269460485082⟩,⟨false,10280746755481⟩⟩, [
        ⟨⟨false,10219265575187⟩,⟨false,10230567841305⟩⟩,
        ⟨⟨true,1005851719809⟩,⟨true,1003903347021⟩⟩,
        ⟨⟨false,99977229609⟩,⟨false,100254629595⟩⟩,
        ⟨⟨true,10117054753⟩,⟨true,10080675439⟩⟩, ⟨⟨false,1027781925⟩,⟨false,1032350340⟩⟩,
        ⟨⟨true,106387608⟩,⟨true,105828279⟩⟩, ⟨⟨false,10992466⟩,⟨false,11059944⟩⟩,
        ⟨⟨true,1158717⟩,⟨true,1150586⟩⟩, ⟨⟨false,121197⟩,⟨false,122271⟩⟩,
        ⟨⟨true,13041⟩,⟨true,12780⟩⟩, ⟨⟨false,1292⟩,⟨false,1459⟩⟩, ⟨⟨true,228⟩,⟨true,78⟩⟩], [
        ⟨⟨false,10269460485082⟩,⟨false,10280746755481⟩⟩,
        ⟨⟨true,1010915783405⟩,⟨true,1008964709398⟩⟩,
        ⟨⟨false,100493285059⟩,⟨false,100771399856⟩⟩,
        ⟨⟨true,10170312640⟩,⟨true,10133814431⟩⟩, ⟨⟨false,1033301722⟩,⟨false,1037887204⟩⟩,
        ⟨⟨true,106967688⟩,⟨true,106406084⟩⟩, ⟨⟨false,11053354⟩,⟨false,11121132⟩⟩,
        ⟨⟨true,1165211⟩,⟨true,1157038⟩⟩, ⟨⟨false,121887⟩,⟨false,122965⟩⟩,
        ⟨⟨true,13109⟩,⟨true,12857⟩⟩, ⟨⟨false,1304⟩,⟨false,1464⟩⟩, ⟨⟨true,230⟩,⟨true,80⟩⟩,
        ⟨⟨true,44⟩,⟨false,104⟩⟩, ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,11536556711162⟩,⟨false,11548803365818⟩⟩, [
        ⟨⟨false,11483578164664⟩,⟨false,11495843863310⟩⟩,
        ⟨⟨true,1089616221427⟩,⟨true,1087513758929⟩⟩,
        ⟨⟨false,105527071691⟩,⟨false,105820844192⟩⟩,
        ⟨⟨true,10488291382⟩,⟨true,10450402173⟩⟩, ⟨⟨false,1052500339⟩,⟨false,1057198419⟩⟩,
        ⟨⟨true,108056562⟩,⟨true,107486532⟩⟩, ⟨⟨false,11104067⟩,⟨false,11172432⟩⟩,
        ⟨⟨true,1166343⟩,⟨true,1158103⟩⟩, ⟨⟨false,121682⟩,⟨false,122813⟩⟩,
        ⟨⟨true,13101⟩,⟨true,12789⟩⟩, ⟨⟨false,1276⟩,⟨false,1491⟩⟩, ⟨⟨true,260⟩,⟨true,62⟩⟩], [
        ⟨⟨false,11536556711162⟩,⟨false,11548803365818⟩⟩,
        ⟨⟨true,1094865737350⟩,⟨true,1092760566243⟩⟩,
        ⟨⟨false,106055525306⟩,⟨false,106350027501⟩⟩,
        ⟨⟨true,10542383006⟩,⟨true,10504372923⟩⟩, ⟨⟨false,1058076123⟩,⟨false,1062791469⟩⟩,
        ⟨⟨true,108640439⟩,⟨true,108068118⟩⟩, ⟨⟨false,11165212⟩,⟨false,11233880⟩⟩,
        ⟨⟨true,1172853⟩,⟨true,1164571⟩⟩, ⟨⟨false,122374⟩,⟨false,123508⟩⟩,
        ⟨⟨true,13169⟩,⟨true,12866⟩⟩, ⟨⟨false,1288⟩,⟨false,1496⟩⟩, ⟨⟨true,262⟩,⟨true,64⟩⟩,
        ⟨⟨true,60⟩,⟨false,136⟩⟩, ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,12323161777671⟩,⟨false,12335887749788⟩⟩, [
        ⟨⟨false,12269111971014⟩,⟨false,12281858678495⟩⟩,
        ⟨⟨true,1130531022277⟩,⟨true,1128350422990⟩⟩,
        ⟨⟨false,107662934959⟩,⟨false,107963658403⟩⟩,
        ⟨⟨true,10601182738⟩,⟨true,10562772582⟩⟩, ⟨⟨false,1058445838⟩,⟨false,1063179968⟩⟩,
        ⟨⟨true,108375242⟩,⟨true,107802801⟩⟩, ⟨⟨false,11120962⟩,⟨false,11189512⟩⟩,
        ⟨⟨true,1167286⟩,⟨true,1158986⟩⟩, ⟨⟨false,121706⟩,⟨false,122886⟩⟩,
        ⟨⟨true,13133⟩,⟨true,12773⟩⟩, ⟨⟨false,1260⟩,⟨false,1523⟩⟩, ⟨⟨true,292⟩,⟨true,46⟩⟩], [
        ⟨⟨false,12323161777671⟩,⟨false,12335887749788⟩⟩,
        ⟨⟨true,1135836887856⟩,⟨true,1133653590701⟩⟩,
        ⟨⟨false,108194370606⟩,⟨false,108495827429⟩⟩,
        ⟨⟨true,10655433430⟩,⟨true,10616901969⟩⟩, ⟨⟨false,1064030103⟩,⟨false,1068781538⟩⟩,
        ⟨⟨true,108959579⟩,⟨true,108384842⟩⟩, ⟨⟨false,11182131⟩,⟨false,11250986⟩⟩,
        ⟨⟨true,1173797⟩,⟨true,1165455⟩⟩, ⟨⟨false,122398⟩,⟨false,123581⟩⟩,
        ⟨⟨true,13201⟩,⟨true,12850⟩⟩, ⟨⟨false,1272⟩,⟨false,1528⟩⟩, ⟨⟨true,294⟩,⟨true,48⟩⟩,
        ⟨⟨true,76⟩,⟨false,168⟩⟩, ⟨⟨true,160⟩,⟨false,80⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,12807436338767⟩,⟨false,12820385476985⟩⟩, [
        ⟨⟨false,12753036274324⟩,⟨false,12766006953051⟩⟩,
        ⟨⟨true,1148843867014⟩,⟨true,1146623958541⟩⟩,
        ⟨⟨false,108361018228⟩,⟨false,108664468615⟩⟩,
        ⟨⟨true,10628300131⟩,⟨true,10589735478⟩⟩, ⟨⟨false,1059498020⟩,⟨false,1064240194⟩⟩,
        ⟨⟨true,108417110⟩,⟨true,107844239⟩⟩, ⟨⟨false,11122589⟩,⟨false,11191201⟩⟩,
        ⟨⟨true,1167377⟩,⟨true,1159026⟩⟩, ⟨⟨false,121690⟩,⟨false,122918⟩⟩,
        ⟨⟨true,13165⟩,⟨true,12757⟩⟩, ⟨⟨false,1244⟩,⟨false,1555⟩⟩, ⟨⟨true,324⟩,⟨true,30⟩⟩], [
        ⟨⟨false,12807436338767⟩,⟨false,12820385476985⟩⟩,
        ⟨⟨true,1154163254798⟩,⟨true,1151940654525⟩⟩,
        ⟨⟨false,108892981797⟩,⟨false,109197166334⟩⟩,
        ⟨⟨true,10682571692⟩,⟨true,10643885666⟩⟩, ⟨⟨false,1065083112⟩,⟨false,1069842593⟩⟩,
        ⟨⟨true,109001480⟩,⟨true,108426314⟩⟩, ⟨⟨false,11183758⟩,⟨false,11252677⟩⟩,
        ⟨⟨true,1173888⟩,⟨true,1165495⟩⟩, ⟨⟨false,122382⟩,⟨false,123613⟩⟩,
        ⟨⟨true,13233⟩,⟨true,12834⟩⟩, ⟨⟨false,1256⟩,⟨false,1560⟩⟩, ⟨⟨true,326⟩,⟨true,32⟩⟩,
        ⟨⟨true,92⟩,⟨false,200⟩⟩, ⟨⟨true,192⟩,⟨false,96⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,13103111162820⟩,⟨false,13116152660647⟩⟩, [
        ⟨⟨false,13048626891380⟩,⟨false,13061690235069⟩⟩,
        ⟨⟨true,1155797466301⟩,⟨true,1153557698244⟩⟩,
        ⟨⟨false,108528636497⟩,⟨false,108833014641⟩⟩,
        ⟨⟨true,10632496295⟩,⟨true,10593896957⟩⟩, ⟨⟨false,1059603725⟩,⟨false,1064347122⟩⟩,
        ⟨⟨true,108419907⟩,⟨true,107846958⟩⟩, ⟨⟨false,11122636⟩,⟨false,11191299⟩⟩,
        ⟨⟨true,1167409⟩,⟨true,1159010⟩⟩, ⟨⟨false,121674⟩,⟨false,122950⟩⟩,
        ⟨⟨true,13197⟩,⟨true,12741⟩⟩, ⟨⟨false,1228⟩,⟨false,1587⟩⟩, ⟨⟨true,356⟩,⟨true,14⟩⟩], [
        ⟨⟨false,13103111162820⟩,⟨false,13116152660647⟩⟩,
        ⟨⟨true,1161118943099⟩,⟨true,1158876484699⟩⟩,
        ⟨⟨false,109060653171⟩,⟨false,109365765588⟩⟩,
        ⟨⟨true,10686769236⟩,⟨true,10648048520⟩⟩, ⟨⟨false,1065188855⟩,⟨false,1069949556⟩⟩,
        ⟨⟨true,109004279⟩,⟨true,108429034⟩⟩, ⟨⟨false,11183805⟩,⟨false,11252775⟩⟩,
        ⟨⟨true,1173920⟩,⟨true,1165479⟩⟩, ⟨⟨false,122366⟩,⟨false,123645⟩⟩,
        ⟨⟨true,13265⟩,⟨true,12818⟩⟩, ⟨⟨false,1240⟩,⟨false,1592⟩⟩, ⟨⟨true,358⟩,⟨true,16⟩⟩,
        ⟨⟨true,108⟩,⟨false,232⟩⟩, ⟨⟨true,224⟩,⟨false,112⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,13282140750229⟩,⟨false,13295211605244⟩⟩, [
        ⟨⟨false,13227647501457⟩,⟨false,13240740265469⟩⟩,
        ⟨⟨true,1157432262735⟩,⟨true,1155182225046⟩⟩,
        ⟨⟨false,108546421253⟩,⟨false,108851011634⟩⟩,
        ⟨⟨true,10632714469⟩,⟨true,10594111288⟩⟩, ⟨⟨false,1059606437⟩,⟨false,1064349936⟩⟩,
        ⟨⟨true,108419971⟩,⟨true,107846973⟩⟩, ⟨⟨false,11122620⟩,⟨false,11191331⟩⟩,
        ⟨⟨true,1167441⟩,⟨true,1158994⟩⟩, ⟨⟨false,121658⟩,⟨false,122982⟩⟩,
        ⟨⟨true,13229⟩,⟨true,12725⟩⟩, ⟨⟨false,1212⟩,⟨false,1619⟩⟩, ⟨⟨true,388⟩,⟨false,2⟩⟩], [
        ⟨⟨false,13282140750229⟩,⟨false,13295211605244⟩⟩,
        ⟨⟨true,1162753847665⟩,⟨true,1160501119628⟩⟩,
        ⟨⟨false,109078439303⟩,⟨false,109383763968⟩⟩,
        ⟨⟨true,10686987429⟩,⟨true,10648262870⟩⟩, ⟨⟨false,1065191568⟩,⟨false,1069952370⟩⟩,
        ⟨⟨true,109004343⟩,⟨true,108429049⟩⟩, ⟨⟨false,11183789⟩,⟨false,11252807⟩⟩,
        ⟨⟨true,1173952⟩,⟨true,1165463⟩⟩, ⟨⟨false,122350⟩,⟨false,123677⟩⟩,
        ⟨⟨true,13297⟩,⟨true,12802⟩⟩, ⟨⟨false,1224⟩,⟨false,1624⟩⟩, ⟨⟨true,390⟩,⟨true,0⟩⟩,
        ⟨⟨true,124⟩,⟨false,264⟩⟩, ⟨⟨true,256⟩,⟨false,128⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 ((grid.drop 112).take 17) = accB112 := by
    decide +kernel

private def accB128 : BandAcc :=
    ⟨true, ⟨⟨false,13389636887918⟩,⟨false,13402724369933⟩⟩, [
        ⟨⟨false,13335141154230⟩,⟨false,13348250571035⟩⟩,
        ⟨⟨true,1156858969445⟩,⟨true,1154602957779⟩⟩,
        ⟨⟨false,108551329361⟩,⟨false,108855991397⟩⟩,
        ⟨⟨true,10632667193⟩,⟨true,10594062999⟩⟩, ⟨⟨false,1059606908⟩,⟨false,1064350465⟩⟩,
        ⟨⟨true,108419986⟩,⟨true,107846940⟩⟩, ⟨⟨false,11122604⟩,⟨false,11191363⟩⟩,
        ⟨⟨true,1167458⟩,⟨true,1158963⟩⟩, ⟨⟨false,121642⟩,⟨false,123014⟩⟩,
        ⟨⟨true,13246⟩,⟨true,12694⟩⟩, ⟨⟨false,1196⟩,⟨false,1651⟩⟩, ⟨⟨true,405⟩,⟨false,33⟩⟩], [
        ⟨⟨false,13389636887918⟩,⟨false,13402724369933⟩⟩,
        ⟨⟨true,1162180530373⟩,⟨true,1159921828581⟩⟩,
        ⟨⟨false,109083347659⟩,⟨false,109388743980⟩⟩,
        ⟨⟨true,10686940151⟩,⟨true,10648214579⟩⟩, ⟨⟨false,1065192039⟩,⟨false,1069952899⟩⟩,
        ⟨⟨true,109004358⟩,⟨true,108429016⟩⟩, ⟨⟨false,11183773⟩,⟨false,11252839⟩⟩,
        ⟨⟨true,1173969⟩,⟨true,1165432⟩⟩, ⟨⟨false,122334⟩,⟨false,123709⟩⟩,
        ⟨⟨true,13314⟩,⟨true,12771⟩⟩, ⟨⟨false,1208⟩,⟨false,1656⟩⟩, ⟨⟨true,407⟩,⟨false,31⟩⟩,
        ⟨⟨true,140⟩,⟨false,296⟩⟩, ⟨⟨true,273⟩,⟨false,159⟩⟩, ⟨⟨true,144⟩,⟨false,288⟩⟩]⟩

private theorem stepB128 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB112 ((grid.drop 128).take 17) = accB128 := by
    decide +kernel

private def accB144 : BandAcc :=
    ⟨true, ⟨⟨false,13453641655244⟩,⟨false,13466749163096⟩⟩, [
        ⟨⟨false,13399132653502⟩,⟨false,13412262163888⟩⟩,
        ⟨⟨true,1155587233532⟩,⟨true,1153327213540⟩⟩,
        ⟨⟨false,108577720158⟩,⟨false,108882530965⟩⟩,
        ⟨⟨true,10632097624⟩,⟨true,10593488644⟩⟩, ⟨⟨false,1059619614⟩,⟨false,1064363349⟩⟩,
        ⟨⟨true,108419717⟩,⟨true,107846619⟩⟩, ⟨⟨false,11122590⟩,⟨false,11191397⟩⟩,
        ⟨⟨true,1167474⟩,⟨true,1158931⟩⟩, ⟨⟨false,121626⟩,⟨false,123046⟩⟩,
        ⟨⟨true,13262⟩,⟨true,12662⟩⟩, ⟨⟨false,1180⟩,⟨false,1683⟩⟩, ⟨⟨true,421⟩,⟨false,65⟩⟩], [
        ⟨⟨false,13453641655244⟩,⟨false,13466749163096⟩⟩,
        ⟨⟨true,1160908508059⟩,⟨true,1158645798710⟩⟩,
        ⟨⟨false,109109744854⟩,⟨false,109415289947⟩⟩,
        ⟨⟨true,10686370434⟩,⟨true,10647640076⟩⟩, ⟨⟨false,1065204750⟩,⟨false,1069965787⟩⟩,
        ⟨⟨true,109004089⟩,⟨true,108428695⟩⟩, ⟨⟨false,11183759⟩,⟨false,11252873⟩⟩,
        ⟨⟨true,1173985⟩,⟨true,1165400⟩⟩, ⟨⟨false,122318⟩,⟨false,123741⟩⟩,
        ⟨⟨true,13330⟩,⟨true,12739⟩⟩, ⟨⟨false,1192⟩,⟨false,1688⟩⟩, ⟨⟨true,423⟩,⟨false,63⟩⟩,
        ⟨⟨true,156⟩,⟨false,328⟩⟩, ⟨⟨true,289⟩,⟨false,191⟩⟩, ⟨⟨true,160⟩,⟨false,320⟩⟩]⟩

private theorem stepB144 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB128 ((grid.drop 144).take 17) = accB144 := by
    decide +kernel

private def accB160 : BandAcc :=
    ⟨true, ⟨⟨false,13491435285398⟩,⟨false,13504560764764⟩⟩, [
        ⟨⟨false,13436903398842⟩,⟨false,13450050950493⟩⟩,
        ⟨⟨true,1154284471321⟩,⟨true,1152021644934⟩⟩,
        ⟨⟨false,108623317495⟩,⟨false,108928304186⟩⟩,
        ⟨⟨true,10630478540⟩,⟨true,10591860705⟩⟩, ⟨⟨false,1059677884⟩,⟨false,1064422074⟩⟩,
        ⟨⟨true,108417616⟩,⟨true,107844451⟩⟩, ⟨⟨false,11122645⟩,⟨false,11191501⟩⟩,
        ⟨⟨true,1167490⟩,⟨true,1158899⟩⟩, ⟨⟨false,121610⟩,⟨false,123078⟩⟩,
        ⟨⟨true,13278⟩,⟨true,12630⟩⟩, ⟨⟨false,1164⟩,⟨false,1715⟩⟩, ⟨⟨true,437⟩,⟨false,97⟩⟩], [
        ⟨⟨false,13491435285398⟩,⟨false,13504560764764⟩⟩,
        ⟨⟨true,1159604933312⟩,⟨true,1157339418600⟩⟩,
        ⟨⟨false,109155371444⟩,⟨false,109461092429⟩⟩,
        ⟨⟨true,10684750281⟩,⟨true,10646011066⟩⟩, ⟨⟨false,1065263060⟩,⟨false,1070024551⟩⟩,
        ⟨⟨true,109001985⟩,⟨true,108426524⟩⟩, ⟨⟨false,11183815⟩,⟨false,11252977⟩⟩,
        ⟨⟨true,1174001⟩,⟨true,1165368⟩⟩, ⟨⟨false,122302⟩,⟨false,123773⟩⟩,
        ⟨⟨true,13346⟩,⟨true,12707⟩⟩, ⟨⟨false,1176⟩,⟨false,1720⟩⟩, ⟨⟨true,439⟩,⟨false,95⟩⟩,
        ⟨⟨true,172⟩,⟨false,360⟩⟩, ⟨⟨true,305⟩,⟨false,223⟩⟩, ⟨⟨true,176⟩,⟨false,352⟩⟩]⟩

private theorem stepB160 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB144 ((grid.drop 160).take 17) = accB160 := by
    decide +kernel

private def accB176 : BandAcc :=
    ⟨true, ⟨⟨false,13513566829538⟩,⟨false,13526706530362⟩⟩, [
        ⟨⟨false,13459007922822⟩,⟨false,13472169750854⟩⟩,
        ⟨⟨true,1153197236434⟩,⟨true,1150932402842⟩⟩,
        ⟨⟨false,108677183880⟩,⟨false,108982340874⟩⟩,
        ⟨⟨true,10627790208⟩,⟨true,10589160479⟩⟩, ⟨⟨false,1059813001⟩,⟨false,1064557994⟩⟩,
        ⟨⟨true,108410801⟩,⟨true,107837541⟩⟩, ⟨⟨false,11122973⟩,⟨false,11191877⟩⟩,
        ⟨⟨true,1167497⟩,⟨true,1158857⟩⟩, ⟨⟨false,121594⟩,⟨false,123110⟩⟩,
        ⟨⟨true,13294⟩,⟨true,12598⟩⟩, ⟨⟨false,1148⟩,⟨false,1747⟩⟩, ⟨⟨true,453⟩,⟨false,129⟩⟩], [
        ⟨⟨false,13513566829538⟩,⟨false,13526706530362⟩⟩,
        ⟨⟨true,1158516349976⟩,⟨true,1156248828967⟩⟩,
        ⟨⟨false,109209305615⟩,⟨false,109515196940⟩⟩,
        ⟨⟨true,10682058518⟩,⟨true,10643307405⟩⟩, ⟨⟨false,1065398351⟩,⟨false,1070160644⟩⟩,
        ⟨⟨true,108995159⟩,⟨true,108419603⟩⟩, ⟨⟨false,11184143⟩,⟨false,11253353⟩⟩,
        ⟨⟨true,1174008⟩,⟨true,1165326⟩⟩, ⟨⟨false,122286⟩,⟨false,123805⟩⟩,
        ⟨⟨true,13362⟩,⟨true,12675⟩⟩, ⟨⟨false,1160⟩,⟨false,1752⟩⟩, ⟨⟨true,455⟩,⟨false,127⟩⟩,
        ⟨⟨true,188⟩,⟨false,392⟩⟩, ⟨⟨true,321⟩,⟨false,255⟩⟩, ⟨⟨true,192⟩,⟨false,384⟩⟩]⟩

private theorem stepB176 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB160 ((grid.drop 176).take 17) = accB176 := by
    decide +kernel

private def accB192 : BandAcc :=
    ⟨true, ⟨⟨false,13526419448851⟩,⟨false,13539569612918⟩⟩, [
        ⟨⟨false,13471834112704⟩,⟨false,13485006440561⟩⟩,
        ⟨⟨true,1152376919113⟩,⟨true,1150110623316⟩⟩,
        ⟨⟨false,108729875959⟩,⟨false,109035182945⟩⟩,
        ⟨⟨true,10624390749⟩,⟨true,10585747740⟩⟩, ⟨⟨false,1060033262⟩,⟨false,1064779375⟩⟩,
        ⟨⟨true,108396491⟩,⟨true,107823098⟩⟩, ⟨⟨false,11123887⟩,⟨false,11192843⟩⟩,
        ⟨⟨true,1167460⟩,⟨true,1158772⟩⟩, ⟨⟨false,121578⟩,⟨false,123142⟩⟩,
        ⟨⟨true,13310⟩,⟨true,12566⟩⟩, ⟨⟨false,1132⟩,⟨false,1779⟩⟩, ⟨⟨true,469⟩,⟨false,161⟩⟩], [
        ⟨⟨false,13526419448851⟩,⟨false,13539569612918⟩⟩,
        ⟨⟨true,1157694327506⟩,⟨true,1155425344898⟩⟩,
        ⟨⟨false,109262108177⟩,⟨false,109568149579⟩⟩,
        ⟨⟨true,10678651867⟩,⟨true,10639887461⟩⟩, ⟨⟨false,1065619083⟩,⟨false,1070382496⟩⟩,
        ⟨⟨true,108980816⟩,⟨true,108405130⟩⟩, ⟨⟨false,11185058⟩,⟨false,11254321⟩⟩,
        ⟨⟨true,1173971⟩,⟨true,1165241⟩⟩, ⟨⟨false,122270⟩,⟨false,123837⟩⟩,
        ⟨⟨true,13378⟩,⟨true,12643⟩⟩, ⟨⟨false,1144⟩,⟨false,1784⟩⟩, ⟨⟨true,471⟩,⟨false,159⟩⟩,
        ⟨⟨true,204⟩,⟨false,424⟩⟩, ⟨⟨true,337⟩,⟨false,287⟩⟩, ⟨⟨true,208⟩,⟨false,416⟩⟩]⟩

private theorem stepB192 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB176 ((grid.drop 192).take 17) = accB192 := by
    decide +kernel

private def accB208 : BandAcc :=
    ⟨true, ⟨⟨false,13533821607545⟩,⟨false,13546979100041⟩⟩, [
        ⟨⟨false,13479213216218⟩,⟨false,13492392893323⟩⟩,
        ⟨⟨true,1151795432641⟩,⟨true,1149528074480⟩⟩,
        ⟨⟨false,108775830655⟩,⟨false,109081262162⟩⟩,
        ⟨⟨true,10620748427⟩,⟨true,10582092174⟩⟩, ⟨⟨false,1060322783⟩,⟨false,1065070236⟩⟩,
        ⟨⟨true,108373432⟩,⟨true,107799868⟩⟩, ⟨⟨false,11125707⟩,⟨false,11194724⟩⟩,
        ⟨⟨true,1167336⟩,⟨true,1158600⟩⟩, ⟨⟨false,121564⟩,⟨false,123176⟩⟩,
        ⟨⟨true,13326⟩,⟨true,12534⟩⟩, ⟨⟨false,1116⟩,⟨false,1811⟩⟩, ⟨⟨true,485⟩,⟨false,193⟩⟩], [
        ⟨⟨false,13533821607545⟩,⟨false,13546979100041⟩⟩,
        ⟨⟨true,1157111013644⟩,⟨true,1154840968725⟩⟩,
        ⟨⟨false,109308208129⟩,⟨false,109614374193⟩⟩,
        ⟨⟨true,10674997963⟩,⟨true,10636220292⟩⟩, ⟨⟨false,1065909527⟩,⟨false,1070674286⟩⟩,
        ⟨⟨true,108957683⟩,⟨true,108381827⟩⟩, ⟨⟨false,11186888⟩,⟨false,11256206⟩⟩,
        ⟨⟨true,1173847⟩,⟨true,1165067⟩⟩, ⟨⟨false,122256⟩,⟨false,123871⟩⟩,
        ⟨⟨true,13394⟩,⟨true,12611⟩⟩, ⟨⟨false,1128⟩,⟨false,1816⟩⟩, ⟨⟨true,487⟩,⟨false,191⟩⟩,
        ⟨⟨true,220⟩,⟨false,456⟩⟩, ⟨⟨true,353⟩,⟨false,319⟩⟩, ⟨⟨true,224⟩,⟨false,448⟩⟩]⟩

private theorem stepB208 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB192 ((grid.drop 208).take 17) = accB208 := by
    decide +kernel

private def accB224 : BandAcc :=
    ⟨true, ⟨⟨false,13538049383428⟩,⟨false,13551211824230⟩⟩, [
        ⟨⟨false,13483422396604⟩,⟨false,13496607031621⟩⟩,
        ⟨⟨true,1151400940316⟩,⟨true,1149132824453⟩⟩,
        ⟨⟨false,108812879869⟩,⟨false,109118410780⟩⟩,
        ⟨⟨true,10617261756⟩,⟨true,10578593254⟩⟩, ⟨⟨false,1060651585⟩,⟨false,1065400488⟩⟩,
        ⟨⟨true,108342381⟩,⟨true,107768611⟩⟩, ⟨⟨false,11128626⟩,⟨false,11197708⟩⟩,
        ⟨⟨true,1167081⟩,⟨true,1158295⟩⟩, ⟨⟨false,121567⟩,⟨false,123227⟩⟩,
        ⟨⟨true,13342⟩,⟨true,12502⟩⟩, ⟨⟨false,1100⟩,⟨false,1843⟩⟩, ⟨⟨true,501⟩,⟨false,225⟩⟩], [
        ⟨⟨false,13538049383428⟩,⟨false,13551211824230⟩⟩,
        ⟨⟨true,1156714771250⟩,⟨true,1154443968172⟩⟩,
        ⟨⟨false,109345422388⟩,⟨false,109651688030⟩⟩,
        ⟨⟨true,10671495694⟩,⟨true,10632705745⟩⟩, ⟨⟨false,1066239806⟩,⟨false,1071006020⟩⟩,
        ⟨⟨true,108926490⟩,⟨true,108350429⟩⟩, ⟨⟨false,11189820⟩,⟨false,11259204⟩⟩,
        ⟨⟨true,1173591⟩,⟨true,1164761⟩⟩, ⟨⟨false,122259⟩,⟨false,123923⟩⟩,
        ⟨⟨true,13410⟩,⟨true,12579⟩⟩, ⟨⟨false,1112⟩,⟨false,1848⟩⟩, ⟨⟨true,503⟩,⟨false,223⟩⟩,
        ⟨⟨true,236⟩,⟨false,488⟩⟩, ⟨⟨true,369⟩,⟨false,351⟩⟩, ⟨⟨true,240⟩,⟨false,480⟩⟩]⟩

private theorem stepB224 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB208 ((grid.drop 224).take 17) = accB224 := by
    decide +kernel

private def accB240 : BandAcc :=
    ⟨true, ⟨⟨false,13540444090183⟩,⟨false,13553609776439⟩⟩, [
        ⟨⟨false,13485802950674⟩,⟨false,13498990833727⟩⟩,
        ⟨⟨true,1151142135819⟩,⟨true,1148873490909⟩⟩,
        ⟨⟨false,108841059856⟩,⟨false,109146667905⟩⟩,
        ⟨⟨true,10614188630⟩,⟨true,10575509448⟩⟩, ⟨⟨false,1060987229⟩,⟨false,1065737578⟩⟩,
        ⟨⟨true,108305684⟩,⟨true,107731686⟩⟩, ⟨⟨false,11132626⟩,⟨false,11201778⟩⟩,
        ⟨⟨true,1166665⟩,⟨true,1157826⟩⟩, ⟨⟨false,121591⟩,⟨false,123299⟩⟩,
        ⟨⟨true,13358⟩,⟨true,12470⟩⟩, ⟨⟨false,1084⟩,⟨false,1875⟩⟩, ⟨⟨true,517⟩,⟨false,257⟩⟩], [
        ⟨⟨false,13540444090183⟩,⟨false,13553609776439⟩⟩,
        ⟨⟨true,1156454423317⟩,⟨true,1154183090384⟩⟩,
        ⟨⟨false,109373770960⟩,⟨false,109680113948⟩⟩,
        ⟨⟨true,10668404126⟩,⟨true,10629603458⟩⟩, ⟨⟨false,1066577470⟩,⟨false,1071345139⟩⟩,
        ⟨⟨true,108889570⟩,⟨true,108313281⟩⟩, ⟨⟨false,11193844⟩,⟨false,11263296⟩⟩,
        ⟨⟨true,1173170⟩,⟨true,1164291⟩⟩, ⟨⟨false,122283⟩,⟨false,123996⟩⟩,
        ⟨⟨true,13426⟩,⟨true,12547⟩⟩, ⟨⟨false,1096⟩,⟨false,1880⟩⟩, ⟨⟨true,519⟩,⟨false,255⟩⟩,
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
        (hz : (⟨⟨false,804999584622⟩,⟨false,814816652727⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 3 bands d0 d1 θ :=
    enclose (p := 3) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,804999584622⟩,⟨false,814816652727⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA240) (ab := accB240)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P3Z97B0
