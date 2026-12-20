import Discharge.CalEarly.P2Z18D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z18B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z18D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1082331758592⟩, ⟨true,1065151889408⟩, ⟨true,1047972020224⟩,
    ⟨true,1030792151040⟩, ⟨true,1013612281856⟩, ⟨true,996432412672⟩, ⟨true,979252543488⟩,
    ⟨true,962072674304⟩, ⟨true,944892805120⟩, ⟨true,927712935936⟩, ⟨true,910533066752⟩,
    ⟨true,893353197568⟩, ⟨true,876173328384⟩, ⟨true,858993459200⟩, ⟨true,841813590016⟩,
    ⟨true,824633720832⟩, ⟨true,807453851648⟩, ⟨true,790273982464⟩, ⟨true,773094113280⟩,
    ⟨true,755914244096⟩, ⟨true,738734374912⟩, ⟨true,721554505728⟩, ⟨true,704374636544⟩,
    ⟨true,687194767360⟩, ⟨true,670014898176⟩, ⟨true,652835028992⟩, ⟨true,635655159808⟩,
    ⟨true,618475290624⟩, ⟨true,601295421440⟩, ⟨true,584115552256⟩, ⟨true,566935683072⟩,
    ⟨true,549755813888⟩, ⟨true,532575944704⟩, ⟨true,515396075520⟩, ⟨true,498216206336⟩,
    ⟨true,481036337152⟩, ⟨true,463856467968⟩, ⟨true,446676598784⟩, ⟨true,429496729600⟩,
    ⟨true,412316860416⟩, ⟨true,395136991232⟩, ⟨true,377957122048⟩, ⟨true,360777252864⟩,
    ⟨true,343597383680⟩, ⟨true,326417514496⟩, ⟨true,309237645312⟩, ⟨true,292057776128⟩,
    ⟨true,274877906944⟩, ⟨true,257698037760⟩, ⟨true,240518168576⟩, ⟨true,223338299392⟩,
    ⟨true,206158430208⟩, ⟨true,188978561024⟩, ⟨true,171798691840⟩, ⟨true,154618822656⟩,
    ⟨true,137438953472⟩, ⟨true,120259084288⟩, ⟨true,103079215104⟩, ⟨true,85899345920⟩,
    ⟨true,68719476736⟩, ⟨true,51539607552⟩, ⟨true,34359738368⟩, ⟨true,17179869184⟩,
    ⟨false,0⟩, ⟨false,17179869184⟩, ⟨false,34359738368⟩, ⟨false,51539607552⟩,
    ⟨false,68719476736⟩, ⟨false,85899345920⟩, ⟨false,103079215104⟩, ⟨false,120259084288⟩,
    ⟨false,137438953472⟩, ⟨false,154618822656⟩, ⟨false,171798691840⟩, ⟨false,188978561024⟩,
    ⟨false,206158430208⟩, ⟨false,223338299392⟩, ⟨false,240518168576⟩, ⟨false,257698037760⟩,
    ⟨false,274877906944⟩, ⟨false,292057776128⟩, ⟨false,309237645312⟩, ⟨false,326417514496⟩,
    ⟨false,343597383680⟩, ⟨false,360777252864⟩, ⟨false,377957122048⟩, ⟨false,395136991232⟩,
    ⟨false,412316860416⟩, ⟨false,429496729600⟩, ⟨false,446676598784⟩, ⟨false,463856467968⟩,
    ⟨false,481036337152⟩, ⟨false,498216206336⟩, ⟨false,515396075520⟩, ⟨false,532575944704⟩,
    ⟨false,549755813888⟩, ⟨false,566935683072⟩, ⟨false,584115552256⟩, ⟨false,601295421440⟩,
    ⟨false,618475290624⟩, ⟨false,635655159808⟩, ⟨false,652835028992⟩, ⟨false,670014898176⟩,
    ⟨false,687194767360⟩, ⟨false,704374636544⟩, ⟨false,721554505728⟩, ⟨false,738734374912⟩,
    ⟨false,755914244096⟩, ⟨false,773094113280⟩, ⟨false,790273982464⟩, ⟨false,807453851648⟩,
    ⟨false,824633720832⟩, ⟨false,841813590016⟩, ⟨false,858993459200⟩, ⟨false,876173328384⟩,
    ⟨false,893353197568⟩, ⟨false,910533066752⟩, ⟨false,927712935936⟩, ⟨false,944892805120⟩,
    ⟨false,962072674304⟩, ⟨false,979252543488⟩, ⟨false,996432412672⟩,
    ⟨false,1013612281856⟩, ⟨false,1030792151040⟩, ⟨false,1047972020224⟩,
    ⟨false,1065151889408⟩, ⟨false,1082331758592⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,14614037388905⟩,⟨false,14616117110706⟩⟩
private def halfA : Iv := ⟨⟨false,3794921464953⟩,⟨false,3794969540519⟩⟩
private def midB : Iv := ⟨⟨false,22415722524843⟩,⟨false,22417918547569⟩⟩
private def halfB : Iv := ⟨⟨false,4006763670980⟩,⟨false,4006831896348⟩⟩
private def midDiff : Iv := ⟨⟨true,7801801436865⟩,⟨true,7801685135935⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3885562565531⟩,⟨true,3885503077384⟩⟩,
    ⟨⟨false,129389180692⟩,⟨false,129389613647⟩⟩, ⟨⟨false,815038805⟩,⟨false,815136913⟩⟩,
    ⟨⟨true,15754627⟩,⟨true,15753594⟩⟩, ⟨⟨true,771227⟩,⟨true,771159⟩⟩,
    ⟨⟨false,15052⟩,⟨false,15058⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3885500573020⟩,⟨false,3885565102392⟩⟩,
    ⟨⟨false,131926690437⟩,⟨false,131927689791⟩⟩, ⟨⟨false,1167755541⟩,⟨false,1167853440⟩⟩,
    ⟨⟨true,13628448⟩,⟨true,13628306⟩⟩, ⟨⟨true,1036419⟩,⟨true,1036321⟩⟩,
    ⟨⟨false,10990⟩,⟨false,10994⟩⟩, ⟨⟨false,1336⟩,⟨false,1340⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1145369376404⟩,⟨false,1145693162186⟩⟩, [
        ⟨⟨false,1139217473292⟩,⟨false,1139544882523⟩⟩,
        ⟨⟨true,117897317589⟩,⟨true,117793604118⟩⟩,
        ⟨⟨false,12256979862⟩,⟨false,12275587708⟩⟩, ⟨⟨true,1286078799⟩,⟨true,1283255150⟩⟩,
        ⟨⟨false,135149789⟩,⟨false,135545431⟩⟩, ⟨⟨true,14367681⟩,⟨true,14314699⟩⟩,
        ⟨⟨false,1524374⟩,⟨false,1531297⟩⟩, ⟨⟨true,164061⟩,⟨true,163151⟩⟩,
        ⟨⟨false,17535⟩,⟨false,17675⟩⟩, ⟨⟨true,1932⟩,⟨true,1874⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1145369376404⟩,⟨false,1145693162186⟩⟩,
        ⟨⟨true,118541478305⟩,⟨true,118437701977⟩⟩,
        ⟨⟨false,12324816932⟩,⟨false,12343480849⟩⟩, ⟨⟨true,1293275619⟩,⟨true,1290440489⟩⟩,
        ⟨⟨false,135914988⟩,⟨false,136312472⟩⟩, ⟨⟨true,14449855⟩,⟨true,14396608⟩⟩,
        ⟨⟨false,1533185⟩,⟨false,1540143⟩⟩, ⟨⟨true,165017⟩,⟨true,164102⟩⟩,
        ⟨⟨false,17636⟩,⟨false,17780⟩⟩, ⟨⟨true,1943⟩,⟨true,1884⟩⟩,
        ⟨⟨false,182⟩,⟨false,233⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1937706892517⟩,⟨false,1938204201994⟩⟩, [
        ⟨⟨false,1929321207322⟩,⟨false,1929824233623⟩⟩,
        ⟨⟨true,176922298401⟩,⟨true,176756630307⟩⟩,
        ⟨⟨false,16711489254⟩,⟨false,16738827303⟩⟩, ⟨⟨true,1627548493⟩,⟨true,1623721041⟩⟩,
        ⟨⟨false,161457453⟩,⟨false,161958770⟩⟩, ⟨⟨true,16431720⟩,⟨true,16368107⟩⟩,
        ⟨⟨false,1686128⟩,⟨false,1694114⟩⟩, ⟨⟨true,177028⟩,⟨true,175989⟩⟩,
        ⟨⟨false,18543⟩,⟨false,18736⟩⟩, ⟨⟨true,2041⟩,⟨true,1932⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1937706892517⟩,⟨false,1938204201994⟩⟩,
        ⟨⟨true,177737206205⟩,⟨true,177571463869⟩⟩,
        ⟨⟨false,16792519328⟩,⟨false,16819928529⟩⟩, ⟨⟨true,1635777466⟩,⟨true,1631936175⟩⟩,
        ⟨⟨false,162303790⟩,⟨false,162807222⟩⟩, ⟨⟨true,16520369⟩,⟨true,16456464⟩⟩,
        ⟨⟨false,1695458⟩,⟨false,1703482⟩⟩, ⟨⟨true,178028⟩,⟨true,176979⟩⟩,
        ⟨⟨false,18645⟩,⟨false,18843⟩⟩, ⟨⟨true,2052⟩,⟨true,1943⟩⟩,
        ⟨⟨false,168⟩,⟨false,267⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2469781297033⟩,⟨false,2470361556803⟩⟩, [
        ⟨⟨false,2460821450328⟩,⟨false,2461408329437⟩⟩,
        ⟨⟨true,201226658491⟩,⟨true,201023990253⟩⟩,
        ⟨⟨false,17856456881⟩,⟨false,17887311516⟩⟩, ⟨⟨true,1683421434⟩,⟨true,1679327886⟩⟩,
        ⟨⟨false,164225912⟩,⟨false,164745714⟩⟩, ⟨⟨true,16573704⟩,⟨true,16508833⟩⟩,
        ⟨⟨false,1693393⟩,⟨false,1701492⟩⟩, ⟨⟨true,177438⟩,⟨true,176348⟩⟩,
        ⟨⟨false,18543⟩,⟨false,18784⟩⟩, ⟨⟨true,2073⟩,⟨true,1916⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2469781297033⟩,⟨false,2470361556803⟩⟩,
        ⟨⟨true,202069456930⟩,⟨true,201866708350⟩⟩,
        ⟨⟨false,17938875235⟩,⟨false,17969803988⟩⟩, ⟨⟨true,1691721282⟩,⟨true,1687613600⟩⟩,
        ⟨⟨false,165075903⟩,⟨false,165597839⟩⟩, ⟨⟨true,16662545⟩,⟨true,16597382⟩⟩,
        ⟨⟨false,1702732⟩,⟨false,1710870⟩⟩, ⟨⟨true,178439⟩,⟨true,177338⟩⟩,
        ⟨⟨false,18645⟩,⟨false,18891⟩⟩, ⟨⟨true,2084⟩,⟨true,1927⟩⟩,
        ⟨⟨false,152⟩,⟨false,299⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2816623530056⟩,⟨false,2817236179208⟩⟩, [
        ⟨⟨false,2807603969918⟩,⟨false,2808223403962⟩⟩,
        ⟨⟨true,206969851801⟩,⟨true,206744804948⟩⟩,
        ⟨⟨false,17975233964⟩,⟨false,18007023593⟩⟩, ⟨⟨true,1686186844⟩,⟨true,1682059925⟩⟩,
        ⟨⟨false,164292395⟩,⟨false,164813385⟩⟩, ⟨⟨true,16575443⟩,⟨true,16510494⟩⟩,
        ⟨⟨false,1693416⟩,⟨false,1701563⟩⟩, ⟨⟨true,177470⟩,⟨true,176332⟩⟩,
        ⟨⟨false,18527⟩,⟨false,18816⟩⟩, ⟨⟨true,2105⟩,⟨true,1900⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2816623530056⟩,⟨false,2817236179208⟩⟩,
        ⟨⟨true,207814026292⟩,⟨true,207588896126⟩⟩,
        ⟨⟨false,18057685736⟩,⟨false,18089549730⟩⟩, ⟨⟨true,1694487548⟩,⟨true,1690346485⟩⟩,
        ⟨⟨false,165142410⟩,⟨false,165665531⟩⟩, ⟨⟨true,16664284⟩,⟨true,16599043⟩⟩,
        ⟨⟨false,1702755⟩,⟨false,1710941⟩⟩, ⟨⟨true,178471⟩,⟨true,177322⟩⟩,
        ⟨⟨false,18629⟩,⟨false,18923⟩⟩, ⟨⟨true,2116⟩,⟨true,1911⟩⟩,
        ⟨⟨false,136⟩,⟨false,331⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3036093314158⟩,⟨false,3036727280269⟩⟩, [
        ⟨⟨false,3027047816032⟩,⟨false,3027688683811⟩⟩,
        ⟨⟨true,204163239231⟩,⟨true,203924306449⟩⟩,
        ⟨⟨false,18026791320⟩,⟨false,18058972410⟩⟩, ⟨⟨true,1685105400⟩,⟨true,1680965903⟩⟩,
        ⟨⟨false,164316753⟩,⟨false,164838187⟩⟩, ⟨⟨true,16574888⟩,⟨true,16509883⟩⟩,
        ⟨⟨false,1693411⟩,⟨false,1701606⟩⟩, ⟨⟨true,177486⟩,⟨true,176300⟩⟩,
        ⟨⟨false,18511⟩,⟨false,18848⟩⟩, ⟨⟨true,2121⟩,⟨true,1868⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3036093314158⟩,⟨false,3036727280269⟩⟩,
        ⟨⟨true,205006868153⟩,⟨true,204767855326⟩⟩,
        ⟨⟨false,18109255353⟩,⟨false,18141510871⟩⟩, ⟨⟨true,1693405815⟩,⟨true,1689252173⟩⟩,
        ⟨⟨false,165166775⟩,⟨false,165690341⟩⟩, ⟨⟨true,16663729⟩,⟨true,16598432⟩⟩,
        ⟨⟨false,1702750⟩,⟨false,1710984⟩⟩, ⟨⟨true,178487⟩,⟨true,177290⟩⟩,
        ⟨⟨false,18613⟩,⟨false,18955⟩⟩, ⟨⟨true,2132⟩,⟨true,1879⟩⟩,
        ⟨⟨false,120⟩,⟨false,363⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3170895879869⟩,⟨false,3171553900582⟩⟩, [
        ⟨⟨false,3161724500375⟩,⟨false,3162389729142⟩⟩,
        ⟨⟨true,198463301210⟩,⟨true,198215491927⟩⟩,
        ⟨⟨false,18277775493⟩,⟨false,18310629994⟩⟩, ⟨⟨true,1673646034⟩,⟨true,1669459948⟩⟩,
        ⟨⟨false,164856996⟩,⟨false,165381574⟩⟩, ⟨⟨true,16548721⟩,⟨true,16483485⟩⟩,
        ⟨⟨false,1694688⟩,⟨false,1702942⟩⟩, ⟨⟨true,177444⟩,⟨true,176210⟩⟩,
        ⟨⟨false,18495⟩,⟨false,18880⟩⟩, ⟨⟨true,2137⟩,⟨true,1836⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3170895879869⟩,⟨false,3171553900582⟩⟩,
        ⟨⟨true,199301181460⟩,⟨true,199053300259⟩⟩,
        ⟨⟨false,18360510675⟩,⟨false,18393439447⟩⟩, ⟨⟨true,1681933316⟩,⟨true,1677733049⟩⟩,
        ⟨⟨false,165707671⟩,⟨false,166234385⟩⟩, ⟨⟨true,16637528⟩,⟨true,16571999⟩⟩,
        ⟨⟨false,1704028⟩,⟨false,1712320⟩⟩, ⟨⟨true,178445⟩,⟨true,177200⟩⟩,
        ⟨⟨false,18597⟩,⟨false,18987⟩⟩, ⟨⟨true,2148⟩,⟨true,1847⟩⟩,
        ⟨⟨false,104⟩,⟨false,395⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3251270464426⟩,⟨false,3251949472409⟩⟩, [
        ⟨⟨false,3241887558126⟩,⟨false,3242574071220⟩⟩,
        ⟨⟨true,192688838475⟩,⟨true,192435231362⟩⟩,
        ⟨⟨false,18699569204⟩,⟨false,18733174579⟩⟩, ⟨⟨true,1642410302⟩,⟨true,1638147400⟩⟩,
        ⟨⟨false,167200661⟩,⟨false,167733049⟩⟩, ⟨⟨true,16370677⟩,⟨true,16304642⟩⟩,
        ⟨⟨false,1708356⟩,⟨false,1716723⟩⟩, ⟨⟨true,176405⟩,⟨true,175116⟩⟩,
        ⟨⟨false,18555⟩,⟨false,18988⟩⟩, ⟨⟨true,2152⟩,⟨true,1803⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3251270464426⟩,⟨false,3251949472409⟩⟩,
        ⟨⟨true,193511054998⟩,⟨true,193257384647⟩⟩,
        ⟨⟨false,18783479886⟩,⟨false,18817159530⟩⟩, ⟨⟨true,1650608259⟩,⟨true,1646331115⟩⟩,
        ⟨⟨false,168058200⟩,⟨false,168592740⟩⟩, ⟨⟨true,16458951⟩,⟨true,16392618⟩⟩,
        ⟨⟨false,1717740⟩,⟨false,1726140⟩⟩, ⟨⟨true,177402⟩,⟨true,176104⟩⟩,
        ⟨⟨false,18657⟩,⟨false,19095⟩⟩, ⟨⟨true,2163⟩,⟨true,1814⟩⟩, ⟨⟨false,88⟩,⟨false,427⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3297790114177⟩,⟨false,3298485178729⟩⟩, [
        ⟨⟨false,3288164256938⟩,⟨false,3288867039372⟩⟩,
        ⟨⟨true,187972509186⟩,⟨true,187715074524⟩⟩,
        ⟨⟨false,19183614500⟩,⟨false,19217896076⟩⟩, ⟨⟨true,1592379934⟩,⟨true,1588020679⟩⟩,
        ⟨⟨false,172407838⟩,⟨false,172952849⟩⟩, ⟨⟨true,15825065⟩,⟨true,15757338⟩⟩,
        ⟨⟨false,1765891⟩,⟨false,1774501⟩⟩, ⟨⟨true,170318⟩,⟨true,168955⟩⟩,
        ⟨⟨false,19183⟩,⟨false,19669⟩⟩, ⟨⟨true,2105⟩,⟨true,1708⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3297790114177⟩,⟨false,3298485178729⟩⟩,
        ⟨⟨true,188769615027⟩,⟨true,188512123101⟩⟩,
        ⟨⟨false,19270138823⟩,⟨false,19304495314⟩⟩, ⟨⟨true,1600303987⟩,⟨true,1595930312⟩⟩,
        ⟨⟨false,173294271⟩,⟨false,173841468⟩⟩, ⟨⟨true,15910272⟩,⟨true,15842242⟩⟩,
        ⟨⟨false,1775602⟩,⟨false,1784245⟩⟩, ⟨⟨true,171280⟩,⟨true,169913⟩⟩,
        ⟨⟨false,19290⟩,⟨false,19780⟩⟩, ⟨⟨true,2116⟩,⟨true,1719⟩⟩, ⟨⟨false,73⟩,⟨false,460⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩, ⟨⟨true,192⟩,⟨false,192⟩⟩,
        ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepA112 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA96 (grid.drop 112) = accA112 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA112 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    joinBand grid 48 stepA48 <|
    joinBand grid 64 stepA64 <|
    joinBand grid 80 stepA80 <|
    joinBand grid 96 stepA96 <|
    stepA112

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,3065669877910⟩,⟨false,3066967056020⟩⟩, [
        ⟨⟨false,3048421754474⟩,⟨false,3049726394016⟩⟩,
        ⟨⟨true,323006364312⟩,⟨true,322649259626⟩⟩,
        ⟨⟨false,34357891778⟩,⟨false,34420752983⟩⟩, ⟨⟨true,3689740505⟩,⟨true,3680184562⟩⟩,
        ⟨⟨false,396418692⟩,⟨false,397769723⟩⟩, ⟨⟨true,43113446⟩,⟨true,42930339⟩⟩,
        ⟨⟨false,4672794⟩,⟨false,4696972⟩⟩, ⟨⟨true,514197⟩,⟨true,511041⟩⟩,
        ⟨⟨false,56126⟩,⟨false,56561⟩⟩, ⟨⟨true,6264⟩,⟨true,6177⟩⟩,
        ⟨⟨false,661⟩,⟨false,716⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩], [
        ⟨⟨false,3065669877910⟩,⟨false,3066967056020⟩⟩,
        ⟨⟨true,324854542725⟩,⟨true,324496818816⟩⟩,
        ⟨⟨false,34556911582⟩,⟨false,34620000642⟩⟩, ⟨⟨true,3711337158⟩,⟨true,3701738172⟩⟩,
        ⟨⟨false,398764793⟩,⟨false,400122613⟩⟩, ⟨⟨true,43371026⟩,⟨true,43186936⟩⟩,
        ⟨⟨false,4700984⟩,⟨false,4725295⟩⟩, ⟨⟨true,517328⟩,⟨true,514149⟩⟩,
        ⟨⟨false,56471⟩,⟨false,56909⟩⟩, ⟨⟨true,6301⟩,⟨true,6215⟩⟩,
        ⟨⟨false,666⟩,⟨false,721⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4679627085755⟩,⟨false,4681492497114⟩⟩, [
        ⟨⟨false,4657569048547⟩,⟨false,4659445636653⟩⟩,
        ⟨⟨true,446665120282⟩,⟨true,446147664632⟩⟩,
        ⟨⟨false,43947898616⟩,⟨false,44033009672⟩⟩, ⟨⟨true,4445266558⟩,⟨true,4433135535⟩⟩,
        ⟨⟨false,456145317⟩,⟨false,457771019⟩⟩, ⟨⟨true,47924118⟩,⟨true,47712967⟩⟩,
        ⟨⟨false,5059064⟩,⟨false,5086051⟩⟩, ⟨⟨true,545931⟩,⟨true,542468⟩⟩,
        ⟨⟨false,58686⟩,⟨false,59186⟩⟩, ⟨⟨true,6503⟩,⟨true,6367⟩⟩,
        ⟨⟨false,657⟩,⟨false,761⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩], [
        ⟨⟨false,4679627085755⟩,⟨false,4681492497114⟩⟩,
        ⟨⟨true,448891081348⟩,⟨true,448372879593⟩⟩,
        ⟨⟨false,44176876168⟩,⟨false,44262260494⟩⟩, ⟨⟨true,4469268808⟩,⟨true,4457088098⟩⟩,
        ⟨⟨false,458685184⟩,⟨false,460318465⟩⟩, ⟨⟨true,48197557⟩,⟨true,47985335⟩⟩,
        ⟨⟨false,5088545⟩,⟨false,5115676⟩⟩, ⟨⟨true,549167⟩,⟨true,545684⟩⟩,
        ⟨⟨false,59038⟩,⟨false,59542⟩⟩, ⟨⟨true,6541⟩,⟨true,6405⟩⟩,
        ⟨⟨false,662⟩,⟨false,766⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5501640388123⟩,⟨false,5503737404059⟩⟩, [
        ⟨⟨false,5478628846544⟩,⟨false,5480738354449⟩⟩,
        ⟨⟨true,485637459429⟩,⟨true,485049043761⟩⟩,
        ⟨⟨false,45849001198⟩,⟨false,45940832878⟩⟩, ⟨⟨true,4541229765⟩,⟨true,4528582414⟩⟩,
        ⟨⟨false,461048520⟩,⟨false,462710783⟩⟩, ⟨⟨true,48183384⟩,⟨true,47969714⟩⟩,
        ⟨⟨false,5072708⟩,⟨false,5099895⟩⟩, ⟨⟨true,546701⟩,⟨true,543181⟩⟩,
        ⟨⟨false,58705⟩,⟨false,59254⟩⟩, ⟨⟨true,6535⟩,⟨true,6351⟩⟩,
        ⟨⟨false,641⟩,⟨false,793⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩], [
        ⟨⟨false,5501640388123⟩,⟨false,5503737404059⟩⟩,
        ⟨⟨true,487911318446⟩,⟨true,487322130198⟩⟩,
        ⟨⟨false,46080437987⟩,⟨false,46172549371⟩⟩, ⟨⟨true,4565361425⟩,⟨true,4552663761⟩⟩,
        ⟨⟨false,463595240⟩,⟨false,465265128⟩⟩, ⟨⟨true,48457197⟩,⟨true,48242454⟩⟩,
        ⟨⟨false,5102212⟩,⟨false,5129540⟩⟩, ⟨⟨true,549938⟩,⟨true,546398⟩⟩,
        ⟨⟨false,59058⟩,⟨false,59610⟩⟩, ⟨⟨true,6573⟩,⟨true,6389⟩⟩,
        ⟨⟨false,646⟩,⟨false,798⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5906669080866⟩,⟨false,5908852029741⟩⟩, [
        ⟨⟨false,5883578847275⟩,⟨false,5885774489325⟩⟩,
        ⟨⟨true,492852523992⟩,⟨true,492232780174⟩⟩,
        ⟨⟨false,46005488430⟩,⟨false,46098663742⟩⟩, ⟨⟨true,4545022500⟩,⟨true,4532325571⟩⟩,
        ⟨⟨false,461142850⟩,⟨false,462806910⟩⟩, ⟨⟨true,48185926⟩,⟨true,47972155⟩⟩,
        ⟨⟨false,5072755⟩,⟨false,5099990⟩⟩, ⟨⟨true,546733⟩,⟨true,543165⟩⟩,
        ⟨⟨false,58689⟩,⟨false,59286⟩⟩, ⟨⟨true,6567⟩,⟨true,6335⟩⟩,
        ⟨⟨false,625⟩,⟨false,825⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩], [
        ⟨⟨false,5906669080866⟩,⟨false,5908852029741⟩⟩,
        ⟨⟨true,495128269730⟩,⟨true,494507748435⟩⟩,
        ⟨⟨false,46236972649⟩,⟨false,46330428048⟩⟩, ⟨⟨true,4569155414⟩,⟨true,4556408157⟩⟩,
        ⟨⟨false,463689603⟩,⟨false,465361288⟩⟩, ⟨⟨true,48459739⟩,⟨true,48244898⟩⟩,
        ⟨⟨false,5102259⟩,⟨false,5129635⟩⟩, ⟨⟨true,549970⟩,⟨true,546382⟩⟩,
        ⟨⟨false,59042⟩,⟨false,59642⟩⟩, ⟨⟨true,6605⟩,⟨true,6373⟩⟩,
        ⟨⟨false,630⟩,⟨false,830⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6099730933398⟩,⟨false,6101956034988⟩⟩, [
        ⟨⟨false,6076619373492⟩,⟨false,6078857284864⟩⟩,
        ⟨⟨true,490517651647⟩,⟨true,489883859834⟩⟩,
        ⟨⟨false,46047846546⟩,⟨false,46141367654⟩⟩, ⟨⟨true,4544137096⟩,⟨true,4531429419⟩⟩,
        ⟨⟨false,461162826⟩,⟨false,462827265⟩⟩, ⟨⟨true,48185474⟩,⟨true,47971648⟩⟩,
        ⟨⟨false,5072747⟩,⟨false,5100030⟩⟩, ⟨⟨true,546750⟩,⟨true,543134⟩⟩,
        ⟨⟨false,58673⟩,⟨false,59318⟩⟩, ⟨⟨true,6584⟩,⟨true,6304⟩⟩,
        ⟨⟨false,609⟩,⟨false,857⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩], [
        ⟨⟨false,6099730933398⟩,⟨false,6101956034988⟩⟩,
        ⟨⟨true,492792950614⟩,⟨true,492158383973⟩⟩,
        ⟨⟨false,46279340847⟩,⟨false,46373142045⟩⟩, ⟨⟨true,4568269770⟩,⟨true,4555511762⟩⟩,
        ⟨⟨false,463709584⟩,⟨false,465381648⟩⟩, ⟨⟨true,48459287⟩,⟨true,48244391⟩⟩,
        ⟨⟨false,5102251⟩,⟨false,5129675⟩⟩, ⟨⟨true,549987⟩,⟨true,546351⟩⟩,
        ⟨⟨false,59026⟩,⟨false,59674⟩⟩, ⟨⟨true,6622⟩,⟨true,6342⟩⟩,
        ⟨⟨false,614⟩,⟨false,862⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6188754723814⟩,⟨false,6191008486747⟩⟩, [
        ⟨⟨false,6165560117670⟩,⟨false,6167826921559⟩⟩,
        ⟨⟨true,486758070438⟩,⟨true,486117798768⟩⟩,
        ⟨⟨false,46213363628⟩,⟨false,46307393511⟩⟩, ⟨⟨true,4536566664⟩,⟨true,4523826525⟩⟩,
        ⟨⟨false,461521050⟩,⟨false,463187654⟩⟩, ⟨⟨true,48168029⟩,⟨true,47954031⟩⟩,
        ⟨⟨false,5073597⟩,⟨false,5100933⟩⟩, ⟨⟨true,546728⟩,⟨true,543064⟩⟩,
        ⟨⟨false,58657⟩,⟨false,59350⟩⟩, ⟨⟨true,6600⟩,⟨true,6272⟩⟩,
        ⟨⟨false,593⟩,⟨false,889⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩], [
        ⟨⟨false,6188754723814⟩,⟨false,6191008486747⟩⟩,
        ⟨⟨true,489029571422⟩,⟨true,488388529857⟩⟩,
        ⟨⟨false,46445037736⟩,⟨false,46539347616⟩⟩, ⟨⟨true,4560690570⟩,⟨true,4547900095⟩⟩,
        ⟨⟨false,464068244⟩,⟨false,465742477⟩⟩, ⟨⟨true,48441817⟩,⟨true,48226753⟩⟩,
        ⟨⟨false,5103103⟩,⟨false,5130579⟩⟩, ⟨⟨true,549965⟩,⟨true,546280⟩⟩,
        ⟨⟨false,59010⟩,⟨false,59706⟩⟩, ⟨⟨true,6638⟩,⟨true,6310⟩⟩,
        ⟨⟨false,598⟩,⟨false,894⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6228467959483⟩,⟨false,6230738698703⟩⟩, [
        ⟨⟨false,6205166860788⟩,⟨false,6207450803598⟩⟩,
        ⟨⟨true,483878485364⟩,⟨true,483235115747⟩⟩,
        ⟨⟨false,46425673911⟩,⟨false,46520124849⟩⟩, ⟨⟨true,4520691309⟩,⟨true,4507906938⟩⟩,
        ⟨⟨false,462724491⟩,⟨false,464395368⟩⟩, ⟨⟨true,48075622⟩,⟨true,47861173⟩⟩,
        ⟨⟨false,5080760⟩,⟨false,5108181⟩⟩, ⟨⟨true,546188⟩,⟨true,542472⟩⟩,
        ⟨⟨false,58677⟩,⟨false,59418⟩⟩, ⟨⟨true,6616⟩,⟨true,6240⟩⟩,
        ⟨⟨false,577⟩,⟨false,921⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩], [
        ⟨⟨false,6228467959483⟩,⟨false,6230738698703⟩⟩,
        ⟨⟨true,486142023638⟩,⟨true,485497888903⟩⟩,
        ⟨⟨false,46657951651⟩,⟨false,46752682705⟩⟩, ⟨⟨true,4544768849⟩,⟨true,4531934098⟩⟩,
        ⟨⟨false,465275292⟩,⟨false,466953799⟩⟩, ⟨⟨true,48349125⟩,⟨true,48133610⟩⟩,
        ⟨⟨false,5110290⟩,⟨false,5137850⟩⟩, ⟨⟨true,549422⟩,⟨true,545686⟩⟩,
        ⟨⟨false,59030⟩,⟨false,59774⟩⟩, ⟨⟨true,6654⟩,⟨true,6278⟩⟩,
        ⟨⟨false,582⟩,⟨false,926⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6245606898813⟩,⟨false,6247886805690⟩⟩, [
        ⟨⟨false,6222213687859⟩,⟨false,6224506880365⟩⟩,
        ⟨⟨true,482116090287⟩,⟨true,481471025864⟩⟩,
        ⟨⟨false,46609167048⟩,⟨false,46703897421⟩⟩, ⟨⟨true,4501450599⟩,⟨true,4488624775⟩⟩,
        ⟨⟨false,464756464⟩,⟨false,466432913⟩⟩, ⟨⟨true,47859527⟩,⟨true,47644343⟩⟩,
        ⟨⟨false,5103881⟩,⟨false,5131433⟩⟩, ⟨⟨true,543716⟩,⟨true,539941⟩⟩,
        ⟨⟨false,58924⟩,⟨false,59714⟩⟩, ⟨⟨true,6612⟩,⟨true,6188⟩⟩,
        ⟨⟨false,561⟩,⟨false,953⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩], [
        ⟨⟨false,6245606898813⟩,⟨false,6247886805690⟩⟩,
        ⟨⟨true,484369968977⟩,⟨true,483724142960⟩⟩,
        ⟨⟨false,46842464875⟩,⟨false,46937475753⟩⟩, ⟨⟨true,4525419642⟩,⟨true,4512543343⟩⟩,
        ⟨⟨false,467318881⟩,⟨false,469002983⟩⟩, ⟨⟨true,48131778⟩,⟨true,47915526⟩⟩,
        ⟨⟨false,5133545⟩,⟨false,5161240⟩⟩, ⟨⟨true,546936⟩,⟨true,543140⟩⟩,
        ⟨⟨false,59278⟩,⟨false,60071⟩⟩, ⟨⟨true,6650⟩,⟨true,6224⟩⟩,
        ⟨⟨false,566⟩,⟨false,958⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
        ⟨⟨true,193⟩,⟨false,191⟩⟩, ⟨⟨true,128⟩,⟨false,256⟩⟩]⟩

private theorem stepB112 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB96 (grid.drop 112) = accB112 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB112 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    joinBand grid 48 stepB48 <|
    joinBand grid 64 stepB64 <|
    joinBand grid 80 stepB80 <|
    joinBand grid 96 stepB96 <|
    stepB112

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨true,708339221740⟩,⟨true,697766994550⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,708339221740⟩,⟨true,697766994550⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z18B1
