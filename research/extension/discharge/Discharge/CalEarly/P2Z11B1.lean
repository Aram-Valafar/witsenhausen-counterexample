import Discharge.CalEarly.P2Z11D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P2Z11B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P2Z11D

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

private def midA : Iv := ⟨⟨false,14584971820118⟩,⟨false,14587051904347⟩⟩
private def halfA : Iv := ⟨⟨false,3794260421882⟩,⟨false,3794308583700⟩⟩
private def midB : Iv := ⟨⟨false,22385050192858⟩,⟨false,22387246732132⟩⟩
private def halfB : Iv := ⟨⟨false,4005817950852⟩,⟨false,4005886244090⟩⟩
private def midDiff : Iv := ⟨⟨true,7800194827788⟩,⟨true,7800078372738⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3884729986342⟩,⟨true,3884670571085⟩⟩,
    ⟨⟨false,129383394815⟩,⟨false,129383829755⟩⟩, ⟨⟨false,813665133⟩,⟨false,813763276⟩⟩,
    ⟨⟨true,15769010⟩,⟨true,15767974⟩⟩, ⟨⟨true,770338⟩,⟨true,770269⟩⟩,
    ⟨⟨false,15077⟩,⟨false,15082⟩⟩, ⟨⟨false,810⟩,⟨false,814⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3884667538544⟩,⟨false,3884733051441⟩⟩,
    ⟨⟨false,131913001115⟩,⟨false,131914002636⟩⟩, ⟨⟨false,1166389727⟩,⟨false,1166487659⟩⟩,
    ⟨⟨true,13630362⟩,⟨true,13630218⟩⟩, ⟨⟨true,1035133⟩,⟨true,1035033⟩⟩,
    ⟨⟨false,11000⟩,⟨false,11004⟩⟩, ⟨⟨false,1334⟩,⟨false,1338⟩⟩, ⟨⟨true,3⟩,⟨true,1⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨true,1⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,1141440154992⟩,⟨false,1141762567093⟩⟩, [
        ⟨⟨false,1135310090303⟩,⟨false,1135636109091⟩⟩,
        ⟨⟨true,117485791024⟩,⟨true,117382557390⟩⟩,
        ⟨⟨false,12213487827⟩,⟨false,12232008090⟩⟩, ⟨⟨true,1281437779⟩,⟨true,1278627535⟩⟩,
        ⟨⟨false,134654755⟩,⟨false,135048503⟩⟩, ⟨⟨true,14314201⟩,⟨true,14261467⟩⟩,
        ⟨⟨false,1518627⟩,⟨false,1525506⟩⟩, ⟨⟨true,163432⟩,⟨true,162525⟩⟩,
        ⟨⟨false,17464⟩,⟨false,17609⟩⟩, ⟨⟨true,1924⟩,⟨true,1867⟩⟩,
        ⟨⟨false,180⟩,⟨false,228⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩], [
        ⟨⟨false,1141440154992⟩,⟨false,1141762567093⟩⟩,
        ⟨⟨true,118127627751⟩,⟨true,118024331557⟩⟩,
        ⟨⟨false,12281076319⟩,⟨false,12299652384⟩⟩, ⟨⟨true,1288607816⟩,⟨true,1285786145⟩⟩,
        ⟨⟨false,135417062⟩,⟨false,135812651⟩⟩, ⟨⟨true,14396059⟩,⟨true,14343066⟩⟩,
        ⟨⟨false,1527402⟩,⟨false,1534321⟩⟩, ⟨⟨true,164387⟩,⟨true,163474⟩⟩,
        ⟨⟨false,17568⟩,⟨false,17712⟩⟩, ⟨⟨true,1937⟩,⟨true,1876⟩⟩,
        ⟨⟨false,180⟩,⟨false,232⟩⟩, ⟨⟨true,48⟩,⟨false,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1931816637606⟩,⟨false,1932311945728⟩⟩, [
        ⟨⟨false,1923458667451⟩,⟨false,1923959668037⟩⟩,
        ⟨⟨true,176360020886⟩,⟨true,176195068198⟩⟩,
        ⟨⟨false,16656286600⟩,⟨false,16683503664⟩⟩, ⟨⟨true,1621983346⟩,⟨true,1618173159⟩⟩,
        ⟨⟨false,160889427⟩,⟨false,161388439⟩⟩, ⟨⟨true,16372361⟩,⟨true,16309034⟩⟩,
        ⟨⟨false,1679910⟩,⟨false,1687850⟩⟩, ⟨⟨true,176359⟩,⟨true,175324⟩⟩,
        ⟨⟨false,18468⟩,⟨false,18668⟩⟩, ⟨⟨true,2033⟩,⟨true,1925⟩⟩,
        ⟨⟨false,166⟩,⟨false,262⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩], [
        ⟨⟨false,1931816637606⟩,⟨false,1932311945728⟩⟩,
        ⟨⟨true,177172142848⟩,⟨true,177007116257⟩⟩,
        ⟨⟨false,16737031471⟩,⟨false,16764319350⟩⟩, ⟨⟨true,1630182598⟩,⟨true,1626358631⟩⟩,
        ⟨⟨false,161732628⟩,⟨false,162233767⟩⟩, ⟨⟨true,16460676⟩,⟨true,16397058⟩⟩,
        ⟨⟨false,1689203⟩,⟨false,1697182⟩⟩, ⟨⟨true,177358⟩,⟨true,176314⟩⟩,
        ⟨⟨false,18577⟩,⟨false,18773⟩⟩, ⟨⟨true,2046⟩,⟨true,1935⟩⟩,
        ⟨⟨false,166⟩,⟨false,266⟩⟩, ⟨⟨true,80⟩,⟨false,18⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2463088545612⟩,⟨false,2463666534609⟩⟩, [
        ⟨⟨false,2454157408125⟩,⟨false,2454741989601⟩⟩,
        ⟨⟨true,200624915531⟩,⟨true,200423070658⟩⟩,
        ⟨⟨false,17799274792⟩,⟨false,17829998278⟩⟩, ⟨⟨true,1677753839⟩,⟨true,1673678326⟩⟩,
        ⟨⟨false,163652568⟩,⟨false,164170010⟩⟩, ⟨⟨true,16514060⟩,⟨true,16449479⟩⟩,
        ⟨⟨false,1687154⟩,⟨false,1695212⟩⟩, ⟨⟨true,176767⟩,⟨true,175682⟩⟩,
        ⟨⟨false,18468⟩,⟨false,18716⟩⟩, ⟨⟨true,2065⟩,⟨true,1909⟩⟩,
        ⟨⟨false,150⟩,⟨false,294⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩], [
        ⟨⟨false,2463088545612⟩,⟨false,2463666534609⟩⟩,
        ⟨⟨true,201464877060⟩,⟨true,201262952187⟩⟩,
        ⟨⟨false,17881405275⟩,⟨false,17912202532⟩⟩, ⟨⟨true,1686023823⟩,⟨true,1681934234⟩⟩,
        ⟨⟨false,164499412⟩,⟨false,165019006⟩⟩, ⟨⟨true,16602567⟩,⟨true,16537694⟩⟩,
        ⟨⟨false,1696460⟩,⟨false,1704557⟩⟩, ⟨⟨true,177768⟩,⟨true,176672⟩⟩,
        ⟨⟨false,18577⟩,⟨false,18821⟩⟩, ⟨⟨true,2078⟩,⟨true,1919⟩⟩,
        ⟨⟨false,150⟩,⟨false,298⟩⟩, ⟨⟨true,112⟩,⟨false,34⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2809746873521⟩,⟨false,2810357133183⟩⟩, [
        ⟨⟨false,2800756079494⟩,⟨false,2801373096782⟩⟩,
        ⟨⟨true,206363556009⟩,⟨true,206139375963⟩⟩,
        ⟨⟨false,17917939384⟩,⟨false,17949596129⟩⟩, ⟨⟨true,1680516255⟩,⟨true,1676407431⟩⟩,
        ⟨⟨false,163718973⟩,⟨false,164237600⟩⟩, ⟨⟨true,16515796⟩,⟨true,16451136⟩⟩,
        ⟨⟨false,1687177⟩,⟨false,1695283⟩⟩, ⟨⟨true,176799⟩,⟨true,175666⟩⟩,
        ⟨⟨false,18452⟩,⟨false,18748⟩⟩, ⟨⟨true,2097⟩,⟨true,1893⟩⟩,
        ⟨⟨false,134⟩,⟨false,326⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩], [
        ⟨⟨false,2809746873521⟩,⟨false,2810357133183⟩⟩,
        ⟨⟨true,207204892110⟩,⟨true,206980629089⟩⟩,
        ⟨⟨false,18000103249⟩,⟨false,18031834007⟩⟩, ⟨⟨true,1688787092⟩,⟨true,1684664183⟩⟩,
        ⟨⟨false,164565839⟩,⟨false,165086617⟩⟩, ⟨⟨true,16604304⟩,⟨true,16539353⟩⟩,
        ⟨⟨false,1696483⟩,⟨false,1704628⟩⟩, ⟨⟨true,177800⟩,⟨true,176656⟩⟩,
        ⟨⟨false,18561⟩,⟨false,18853⟩⟩, ⟨⟨true,2110⟩,⟨true,1903⟩⟩,
        ⟨⟨false,134⟩,⟨false,330⟩⟩, ⟨⟨true,144⟩,⟨false,50⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 ((grid.drop 48).take 17) = accA48 := by
    decide +kernel

private def accA64 : BandAcc :=
    ⟨true, ⟨⟨false,3029317409852⟩,⟨false,3029948929510⟩⟩, [
        ⟨⟨false,3020300657851⟩,⟨false,3020939051761⟩⟩,
        ⟨⟨true,203554977045⟩,⟨true,203316922822⟩⟩,
        ⟨⟨false,17969536888⟩,⟨false,18001585027⟩⟩, ⟨⟨true,1679433917⟩,⟨true,1675312514⟩⟩,
        ⟨⟨false,163743352⟩,⟨false,164262423⟩⟩, ⟨⟨true,16515241⟩,⟨true,16450525⟩⟩,
        ⟨⟨false,1687172⟩,⟨false,1695326⟩⟩, ⟨⟨true,176815⟩,⟨true,175634⟩⟩,
        ⟨⟨false,18436⟩,⟨false,18780⟩⟩, ⟨⟨true,2113⟩,⟨true,1861⟩⟩,
        ⟨⟨false,118⟩,⟨false,358⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩], [
        ⟨⟨false,3029317409852⟩,⟨false,3029948929510⟩⟩,
        ⟨⟨true,204395767126⟩,⟨true,204157633200⟩⟩,
        ⟨⟨false,18051713027⟩,⟨false,18083835239⟩⟩, ⟨⟨true,1687704464⟩,⟨true,1683568975⟩⟩,
        ⟨⟨false,164590226⟩,⟨false,165111447⟩⟩, ⟨⟨true,16603749⟩,⟨true,16538741⟩⟩,
        ⟨⟨false,1696478⟩,⟨false,1704671⟩⟩, ⟨⟨true,177816⟩,⟨true,176624⟩⟩,
        ⟨⟨false,18545⟩,⟨false,18885⟩⟩, ⟨⟨true,2126⟩,⟨true,1871⟩⟩,
        ⟨⟨false,118⟩,⟨false,362⟩⟩, ⟨⟨true,160⟩,⟨false,82⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩,
        ⟨⟨true,144⟩,⟨false,96⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepA64 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA48 ((grid.drop 64).take 17) = accA64 := by
    decide +kernel

private def accA80 : BandAcc :=
    ⟨true, ⟨⟨false,3164316746343⟩,⟨false,3164972311501⟩⟩, [
        ⟨⟨false,3155173921336⟩,⟨false,3155836667141⟩⟩,
        ⟨⟨true,197846515435⟩,⟨true,197599581575⟩⟩,
        ⟨⟨false,18220904036⟩,⟨false,18253625740⟩⟩, ⟨⟨true,1667956804⟩,⟨true,1663788782⟩⟩,
        ⟨⟨false,164284441⟩,⟨false,164806660⟩⟩, ⟨⟨true,16489031⟩,⟨true,16424084⟩⟩,
        ⟨⟨false,1688450⟩,⟨false,1696662⟩⟩, ⟨⟨true,176773⟩,⟨true,175544⟩⟩,
        ⟨⟨false,18420⟩,⟨false,18812⟩⟩, ⟨⟨true,2129⟩,⟨true,1829⟩⟩,
        ⟨⟨false,102⟩,⟨false,390⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩], [
        ⟨⟨false,3164316746343⟩,⟨false,3164972311501⟩⟩,
        ⟨⟨true,198681547958⟩,⟨true,198434542527⟩⟩,
        ⟨⟨false,18303351748⟩,⟨false,18336147366⟩⟩, ⟨⟨true,1676214200⟩,⟨true,1672032054⟩⟩,
        ⟨⟨false,165131968⟩,⟨false,165656339⟩⟩, ⟨⟨true,16577505⟩,⟨true,16512268⟩⟩,
        ⟨⟨false,1697756⟩,⟨false,1706008⟩⟩, ⟨⟨true,177774⟩,⟨true,176534⟩⟩,
        ⟨⟨false,18529⟩,⟨false,18917⟩⟩, ⟨⟨true,2142⟩,⟨true,1839⟩⟩,
        ⟨⟨false,102⟩,⟨false,394⟩⟩, ⟨⟨true,176⟩,⟨false,114⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩,
        ⟨⟨true,160⟩,⟨false,128⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepA80 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA64 ((grid.drop 80).take 17) = accA80 := by
    decide +kernel

private def accA96 : BandAcc :=
    ⟨true, ⟨⟨false,3244889990673⟩,⟨false,3245566566757⟩⟩, [
        ⟨⟨false,3235535118890⟩,⟨false,3236219172977⟩⟩,
        ⟨⟨true,192057811023⟩,⟨true,191805069979⟩⟩,
        ⟨⟨false,18643735458⟩,⟨false,18677209032⟩⟩, ⟨⟨true,1636644470⟩,⟨true,1632399534⟩⟩,
        ⟨⟨false,166633830⟩,⟨false,167163869⟩⟩, ⟨⟨true,16310554⟩,⟨true,16244805⟩⟩,
        ⟨⟨false,1702154⟩,⟨false,1710474⟩⟩, ⟨⟨true,175730⟩,⟨true,174448⟩⟩,
        ⟨⟨false,18480⟩,⟨false,18920⟩⟩, ⟨⟨true,2144⟩,⟨true,1796⟩⟩, ⟨⟨false,86⟩,⟨false,422⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩], [
        ⟨⟨false,3244889990673⟩,⟨false,3245566566757⟩⟩,
        ⟨⟨true,192877141429⟩,⟨true,192624337509⟩⟩,
        ⟨⟨false,18727361540⟩,⟨false,18760909023⟩⟩, ⟨⟨true,1644812327⟩,⟨true,1640553201⟩⟩,
        ⟨⟨false,167488238⟩,⟨false,168020445⟩⟩, ⟨⟨true,16398493⟩,⟨true,16332453⟩⟩,
        ⟨⟨false,1711500⟩,⟨false,1719861⟩⟩, ⟨⟨true,176727⟩,⟨true,175432⟩⟩,
        ⟨⟨false,18589⟩,⟨false,19025⟩⟩, ⟨⟨true,2157⟩,⟨true,1806⟩⟩, ⟨⟨false,86⟩,⟨false,426⟩⟩,
        ⟨⟨true,192⟩,⟨false,146⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩, ⟨⟨true,176⟩,⟨false,160⟩⟩,
        ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepA96 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA80 ((grid.drop 96).take 17) = accA96 := by
    decide +kernel

private def accA112 : BandAcc :=
    ⟨true, ⟨⟨false,3291572228345⟩,⟨false,3292264899734⟩⟩, [
        ⟨⟨false,3281973569258⟩,⟨false,3282673931850⟩⟩,
        ⟨⟨true,187325117727⟩,⟨true,187068538286⟩⟩,
        ⟨⟨false,19129447775⟩,⟨false,19163599260⟩⟩, ⟨⟨true,1586443117⟩,⟨true,1582101602⟩⟩,
        ⟨⟨false,171858665⟩,⟨false,172401350⟩⟩, ⟨⟨true,15763108⟩,⟨true,15695664⟩⟩,
        ⟨⟨false,1759882⟩,⟨false,1768444⟩⟩, ⟨⟨true,169625⟩,⟨true,168268⟩⟩,
        ⟨⟨false,19111⟩,⟨false,19602⟩⟩, ⟨⟨true,2097⟩,⟨true,1701⟩⟩, ⟨⟨false,71⟩,⟨false,455⟩⟩,
        ⟨⟨true,208⟩,⟨false,178⟩⟩], [
        ⟨⟨false,3291572228345⟩,⟨false,3292264899734⟩⟩,
        ⟨⟨true,188119251669⟩,⟨true,187862615333⟩⟩,
        ⟨⟨false,19215696358⟩,⟨false,19249922393⟩⟩, ⟨⟨true,1594336145⟩,⟨true,1589980264⟩⟩,
        ⟨⟨false,172742059⟩,⟨false,173286953⟩⟩, ⟨⟨true,15847969⟩,⟨true,15780226⟩⟩,
        ⟨⟨false,1769557⟩,⟨false,1778159⟩⟩, ⟨⟨true,170586⟩,⟨true,169218⟩⟩,
        ⟨⟨false,19223⟩,⟨false,19713⟩⟩, ⟨⟨true,2110⟩,⟨true,1711⟩⟩, ⟨⟨false,71⟩,⟨false,459⟩⟩,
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
    ⟨true, ⟨⟨false,3053026545742⟩,⟨false,3054316856777⟩⟩, [
        ⟨⟨false,3035853587560⟩,⟨false,3037151632348⟩⟩,
        ⟨⟨true,321636450324⟩,⟨true,321278313207⟩⟩,
        ⟨⟨false,34207607679⟩,⟨false,34270747527⟩⟩, ⟨⟨true,3673233733⟩,⟨true,3663631567⟩⟩,
        ⟨⟨false,394587109⟩,⟨false,395944698⟩⟩, ⟨⟨true,42910754⟩,⟨true,42726792⟩⟩,
        ⟨⟨false,4650080⟩,⟨false,4674363⟩⟩, ⟨⟨true,511668⟩,⟨true,508496⟩⟩,
        ⟨⟨false,55840⟩,⟨false,56277⟩⟩, ⟨⟨true,6232⟩,⟨true,6141⟩⟩,
        ⟨⟨false,660⟩,⟨false,712⟩⟩, ⟨⟨true,102⟩,⟨true,52⟩⟩], [
        ⟨⟨false,3053026545742⟩,⟨false,3054316856777⟩⟩,
        ⟨⟨true,323476328295⟩,⟨true,323117592043⟩⟩,
        ⟨⟨false,34405711134⟩,⟨false,34469077551⟩⟩, ⟨⟨true,3694728480⟩,⟨true,3685083322⟩⟩,
        ⟨⟨false,396921842⟩,⟨false,398286223⟩⟩, ⟨⟨true,43167065⟩,⟨true,42982116⟩⟩,
        ⟨⟨false,4678126⟩,⟨false,4702551⟩⟩, ⟨⟨true,514782⟩,⟨true,511586⟩⟩,
        ⟨⟨false,56183⟩,⟨false,56621⟩⟩, ⟨⟨true,6269⟩,⟨true,6180⟩⟩,
        ⟨⟨false,661⟩,⟨false,717⟩⟩, ⟨⟨true,102⟩,⟨true,53⟩⟩, ⟨⟨true,13⟩,⟨false,37⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,4662162156046⟩,⟨false,4664018158579⟩⟩, [
        ⟨⟨false,4640194941112⟩,⟨false,4642062496775⟩⟩,
        ⟨⟨true,444909078909⟩,⟨true,444389733378⟩⟩,
        ⟨⟨false,43766179302⟩,⟨false,43851709241⟩⟩, ⟨⟨true,4426201223⟩,⟨true,4414007769⟩⟩,
        ⟨⟨false,454101205⟩,⟨false,455735116⟩⟩, ⟨⟨true,47703914⟩,⟨true,47491750⟩⟩,
        ⟨⟨false,5034870⟩,⟨false,5061979⟩⟩, ⟨⟨true,543275⟩,⟨true,539797⟩⟩,
        ⟨⟨false,58388⟩,⟨false,58888⟩⟩, ⟨⟨true,6471⟩,⟨true,6330⟩⟩,
        ⟨⟨false,656⟩,⟨false,757⟩⟩, ⟨⟨true,134⟩,⟨true,36⟩⟩], [
        ⟨⟨false,4662162156046⟩,⟨false,4664018158579⟩⟩,
        ⟨⟨true,447125451382⟩,⟨true,446605385054⟩⟩,
        ⟨⟨false,43994134572⟩,⟨false,44079936286⟩⟩, ⟨⟨true,4450092754⟩,⟨true,4437849665⟩⟩,
        ⟨⟨false,456628963⟩,⟨false,458270463⟩⟩, ⟨⟨true,47976023⟩,⟨true,47762787⟩⟩,
        ⟨⟨false,5064206⟩,⟨false,5091463⟩⟩, ⟨⟨true,546499⟩,⟨true,542993⟩⟩,
        ⟨⟨false,58738⟩,⟨false,59243⟩⟩, ⟨⟨true,6508⟩,⟨true,6369⟩⟩,
        ⟨⟨false,657⟩,⟨false,762⟩⟩, ⟨⟨true,134⟩,⟨true,37⟩⟩, ⟨⟨true,29⟩,⟨false,69⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,5482668010108⟩,⟨false,5484754738803⟩⟩, [
        ⟨⟨false,5459749353359⟩,⟨false,5461848983928⟩⟩,
        ⟨⟨true,483803363697⟩,⟨true,483212496636⟩⟩,
        ⟨⟨false,45663099815⟩,⟨false,45755403394⟩⟩, ⟨⟨true,4521941989⟩,⟨true,4509228432⟩⟩,
        ⟨⟨false,458991990⟩,⟨false,460662709⟩⟩, ⟨⟨true,47962506⟩,⟨true,47747810⟩⟩,
        ⟨⟨false,5048477⟩,⟨false,5075783⟩⟩, ⟨⟨true,544042⟩,⟨true,540508⟩⟩,
        ⟨⟨false,58407⟩,⟨false,58956⟩⟩, ⟨⟨true,6503⟩,⟨true,6314⟩⟩,
        ⟨⟨false,640⟩,⟨false,789⟩⟩, ⟨⟨true,166⟩,⟨true,20⟩⟩], [
        ⟨⟨false,5482668010108⟩,⟨false,5484754738803⟩⟩,
        ⟨⟨true,486067521372⟩,⟨true,485475908032⟩⟩,
        ⟨⟨false,45893508178⟩,⟨false,45986089945⟩⟩, ⟨⟨true,4545962587⟩,⟨true,4533198771⟩⟩,
        ⟨⟨false,461526581⟩,⟨false,463204939⟩⟩, ⟨⟨true,48234986⟩,⟨true,48019217⟩⟩,
        ⟨⟨false,5077833⟩,⟨false,5105289⟩⟩, ⟨⟨true,547267⟩,⟨true,543706⟩⟩,
        ⟨⟨false,58757⟩,⟨false,59311⟩⟩, ⟨⟨true,6540⟩,⟨true,6353⟩⟩,
        ⟨⟨false,641⟩,⟨false,794⟩⟩, ⟨⟨true,166⟩,⟨true,21⟩⟩, ⟨⟨true,45⟩,⟨false,101⟩⟩,
        ⟨⟨true,96⟩,⟨false,48⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,5887428030144⟩,⟨false,5889600399203⟩⟩, [
        ⟨⟨false,5864430773282⟩,⟨false,5866616251837⟩⟩,
        ⟨⟨true,491011489513⟩,⟨true,490388967909⟩⟩,
        ⟨⟨false,45819391335⟩,⟨false,45913049639⟩⟩, ⟨⟨true,4525729629⟩,⟨true,4512966152⟩⟩,
        ⟨⟨false,459086164⟩,⟨false,460758691⟩⟩, ⟨⟨true,47965044⟩,⟨true,47750247⟩⟩,
        ⟨⟨false,5048523⟩,⟨false,5075878⟩⟩, ⟨⟨true,544074⟩,⟨true,540492⟩⟩,
        ⟨⟨false,58391⟩,⟨false,58988⟩⟩, ⟨⟨true,6535⟩,⟨true,6298⟩⟩,
        ⟨⟨false,624⟩,⟨false,821⟩⟩, ⟨⟨true,198⟩,⟨true,4⟩⟩], [
        ⟨⟨false,5887428030144⟩,⟨false,5889600399203⟩⟩,
        ⟨⟨true,493277531235⟩,⟨true,492654258536⟩⟩,
        ⟨⟨false,46049847051⟩,⟨false,46143783929⟩⟩, ⟨⟨true,4549751482⟩,⟨true,4536937722⟩⟩,
        ⟨⟨false,461620790⟩,⟨false,463300954⟩⟩, ⟨⟨true,48237524⟩,⟨true,48021654⟩⟩,
        ⟨⟨false,5077879⟩,⟨false,5105384⟩⟩, ⟨⟨true,547299⟩,⟨true,543690⟩⟩,
        ⟨⟨false,58741⟩,⟨false,59343⟩⟩, ⟨⟨true,6572⟩,⟨true,6337⟩⟩,
        ⟨⟨false,625⟩,⟨false,826⟩⟩, ⟨⟨true,198⟩,⟨true,5⟩⟩, ⟨⟨true,61⟩,⟨false,133⟩⟩,
        ⟨⟨true,128⟩,⟨false,64⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 ((grid.drop 48).take 17) = accB48 := by
    decide +kernel

private def accB64 : BandAcc :=
    ⟨true, ⟨⟨false,6080591072680⟩,⟨false,6082805500733⟩⟩, [
        ⟨⟨false,6057572471794⟩,⟨false,6059800128109⟩⟩,
        ⟨⟨true,488674953698⟩,⟨true,488038207731⟩⟩,
        ⟨⟨false,45861780484⟩,⟨false,45955789015⟩⟩, ⟨⟨true,4524843591⟩,⟨true,4512069244⟩⟩,
        ⟨⟨false,459106153⟩,⟨false,460779062⟩⟩, ⟨⟨true,47964591⟩,⟨true,47749740⟩⟩,
        ⟨⟨false,5048515⟩,⟨false,5075918⟩⟩, ⟨⟨true,544091⟩,⟨true,540461⟩⟩,
        ⟨⟨false,58375⟩,⟨false,59020⟩⟩, ⟨⟨true,6552⟩,⟨true,6267⟩⟩,
        ⟨⟨false,608⟩,⟨false,853⟩⟩, ⟨⟨true,215⟩,⟨false,27⟩⟩], [
        ⟨⟨false,6080591072680⟩,⟨false,6082805500733⟩⟩,
        ⟨⟨true,490940548298⟩,⟨true,490303053900⟩⟩,
        ⟨⟨false,46092246293⟩,⟨false,46186533397⟩⟩, ⟨⟨true,4548865205⟩,⟨true,4536040575⟩⟩,
        ⟨⟨false,461640786⟩,⟨false,463321331⟩⟩, ⟨⟨true,48237071⟩,⟨true,48021147⟩⟩,
        ⟨⟨false,5077871⟩,⟨false,5105424⟩⟩, ⟨⟨true,547316⟩,⟨true,543659⟩⟩,
        ⟨⟨false,58725⟩,⟨false,59375⟩⟩, ⟨⟨true,6589⟩,⟨true,6306⟩⟩,
        ⟨⟨false,609⟩,⟨false,858⟩⟩, ⟨⟨true,215⟩,⟨false,26⟩⟩, ⟨⟨true,77⟩,⟨false,165⟩⟩,
        ⟨⟨true,145⟩,⟨false,95⟩⟩, ⟨⟨true,80⟩,⟨false,160⟩⟩]⟩

private theorem stepB64 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB48 ((grid.drop 64).take 17) = accB64 := by
    decide +kernel

private def accB80 : BandAcc :=
    ⟨true, ⟨⟨false,6169768754116⟩,⟨false,6172011836025⟩⟩, [
        ⟨⟨false,6146666964590⟩,⟨false,6148923509667⟩⟩,
        ⟨⟨true,484908969658⟩,⟨true,484265652892⟩⟩,
        ⟨⟨false,46027574722⟩,⟨false,46122099562⟩⟩, ⟨⟨true,4517260743⟩,⟨true,4504453442⟩⟩,
        ⟨⟨false,459464948⟩,⟨false,461140054⟩⟩, ⟨⟨true,47947116⟩,⟨true,47732096⟩⟩,
        ⟨⟨false,5049367⟩,⟨false,5076822⟩⟩, ⟨⟨true,544069⟩,⟨true,540390⟩⟩,
        ⟨⟨false,58359⟩,⟨false,59052⟩⟩, ⟨⟨true,6568⟩,⟨true,6235⟩⟩,
        ⟨⟨false,592⟩,⟨false,885⟩⟩, ⟨⟨true,231⟩,⟨false,59⟩⟩], [
        ⟨⟨false,6169768754116⟩,⟨false,6172011836025⟩⟩,
        ⟨⟨true,487170759899⟩,⟨true,486526699717⟩⟩,
        ⟨⟨false,46258220637⟩,⟨false,46353023949⟩⟩, ⟨⟨true,4541273582⟩,⟨true,4528415981⟩⟩,
        ⟨⟨false,462000018⟩,⟨false,463682763⟩⟩, ⟨⟨true,48219576⟩,⟨true,48003481⟩⟩,
        ⟨⟨false,5078725⟩,⟨false,5106329⟩⟩, ⟨⟨true,547294⟩,⟨true,543588⟩⟩,
        ⟨⟨false,58709⟩,⟨false,59407⟩⟩, ⟨⟨true,6605⟩,⟨true,6274⟩⟩,
        ⟨⟨false,593⟩,⟨false,890⟩⟩, ⟨⟨true,231⟩,⟨false,58⟩⟩, ⟨⟨true,93⟩,⟨false,197⟩⟩,
        ⟨⟨true,161⟩,⟨false,127⟩⟩, ⟨⟨true,96⟩,⟨false,192⟩⟩]⟩

private theorem stepB80 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB64 ((grid.drop 80).take 17) = accB80 := by
    decide +kernel

private def accB96 : BandAcc :=
    ⟨true, ⟨⟨false,6209599154116⟩,⟨false,6211859235341⟩⟩, [
        ⟨⟨false,6186390569172⟩,⟨false,6188664279244⟩⟩,
        ⟨⟨true,482021076514⟩,⟨true,481374616998⟩⟩,
        ⟨⟨false,46240483687⟩,⟨false,46335435963⟩⟩, ⟨⟨true,4501341676⟩,⟨true,4488489446⟩⟩,
        ⟨⟨false,460671623⟩,⟨false,462351068⟩⟩, ⟨⟨true,47854465⟩,⟨true,47638989⟩⟩,
        ⟨⟨false,5056549⟩,⟨false,5084089⟩⟩, ⟨⟨true,543526⟩,⟨true,539796⟩⟩,
        ⟨⟨false,58379⟩,⟨false,59120⟩⟩, ⟨⟨true,6584⟩,⟨true,6203⟩⟩,
        ⟨⟨false,576⟩,⟨false,917⟩⟩, ⟨⟨true,247⟩,⟨false,91⟩⟩], [
        ⟨⟨false,6209599154116⟩,⟨false,6211859235341⟩⟩,
        ⟨⟨true,484274881927⟩,⟨true,483627683885⟩⟩,
        ⟨⟨false,46471734868⟩,⟨false,46566965733⟩⟩, ⟨⟨true,4525308024⟩,⟨true,4512405453⟩⟩,
        ⟨⟨false,463210310⟩,⟨false,464897397⟩⟩, ⟨⟨true,48126641⟩,⟨true,47910090⟩⟩,
        ⟨⟨false,5085931⟩,⟨false,5113620⟩⟩, ⟨⟨true,546751⟩,⟨true,542992⟩⟩,
        ⟨⟨false,58729⟩,⟨false,59475⟩⟩, ⟨⟨true,6621⟩,⟨true,6242⟩⟩,
        ⟨⟨false,577⟩,⟨false,922⟩⟩, ⟨⟨true,247⟩,⟨false,90⟩⟩, ⟨⟨true,109⟩,⟨false,229⟩⟩,
        ⟨⟨true,177⟩,⟨false,159⟩⟩, ⟨⟨true,112⟩,⟨false,224⟩⟩]⟩

private theorem stepB96 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB80 ((grid.drop 96).take 17) = accB96 := by
    decide +kernel

private def accB112 : BandAcc :=
    ⟨true, ⟨⟨false,6226809888764⟩,⟨false,6229079163679⟩⟩, [
        ⟨⟨false,6203508819614⟩,⟨false,6205791807347⟩⟩,
        ⟨⟨true,480251445977⟩,⟨true,479603269971⟩⟩,
        ⟨⟨false,46424714637⟩,⟨false,46519950709⟩⟩, ⟨⟨true,4482025221⟩,⟨true,4469130880⟩⟩,
        ⟨⟨false,462711419⟩,⟨false,464396532⟩⟩, ⟨⟨true,47637556⟩,⟨true,47421334⟩⟩,
        ⟨⟨false,5079754⟩,⟨false,5107427⟩⟩, ⟨⟨true,541047⟩,⟨true,537258⟩⟩,
        ⟨⟨false,58626⟩,⟨false,59416⟩⟩, ⟨⟨true,6580⟩,⟨true,6151⟩⟩,
        ⟨⟨false,560⟩,⟨false,949⟩⟩, ⟨⟨true,263⟩,⟨false,123⟩⟩], [
        ⟨⟨false,6226809888764⟩,⟨false,6229079163679⟩⟩,
        ⟨⟨true,482495553614⟩,⟨true,481846642705⟩⟩,
        ⟨⟨false,46656989852⟩,⟨false,46752504903⟩⟩, ⟨⟨true,4505882662⟩,⟨true,4492937885⟩⟩,
        ⟨⟨false,465261768⟩,⟨false,466954539⟩⟩, ⟨⟨true,47908475⟩,⟨true,47691176⟩⟩,
        ⟨⟨false,5109271⟩,⟨false,5137096⟩⟩, ⟨⟨true,544257⟩,⟨true,540438⟩⟩,
        ⟨⟨false,58978⟩,⟨false,59774⟩⟩, ⟨⟨true,6617⟩,⟨true,6187⟩⟩,
        ⟨⟨false,561⟩,⟨false,954⟩⟩, ⟨⟨true,263⟩,⟨false,122⟩⟩, ⟨⟨true,125⟩,⟨false,261⟩⟩,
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
        (hz : (⟨⟨true,856350402402⟩,⟨true,845778175212⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 2 bands d0 d1 θ :=
    enclose (p := 2) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,856350402402⟩,⟨true,845778175212⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA112) (ab := accB112)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P2Z11B1
