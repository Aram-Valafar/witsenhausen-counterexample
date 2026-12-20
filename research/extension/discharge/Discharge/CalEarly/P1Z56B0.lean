import Discharge.CalEarly.P1Z56D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z56B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z56D

set_option maxHeartbeats 4000000
set_option maxRecDepth 12000
set_option Elab.async false

private def grid : List SN := [
    ⟨true,1099511627776⟩, ⟨true,1065151889408⟩, ⟨true,1030792151040⟩, ⟨true,996432412672⟩,
    ⟨true,962072674304⟩, ⟨true,927712935936⟩, ⟨true,893353197568⟩, ⟨true,858993459200⟩,
    ⟨true,824633720832⟩, ⟨true,790273982464⟩, ⟨true,755914244096⟩, ⟨true,721554505728⟩,
    ⟨true,687194767360⟩, ⟨true,652835028992⟩, ⟨true,618475290624⟩, ⟨true,584115552256⟩,
    ⟨true,549755813888⟩, ⟨true,515396075520⟩, ⟨true,481036337152⟩, ⟨true,446676598784⟩,
    ⟨true,412316860416⟩, ⟨true,377957122048⟩, ⟨true,343597383680⟩, ⟨true,309237645312⟩,
    ⟨true,274877906944⟩, ⟨true,240518168576⟩, ⟨true,206158430208⟩, ⟨true,171798691840⟩,
    ⟨true,137438953472⟩, ⟨true,103079215104⟩, ⟨true,68719476736⟩, ⟨true,34359738368⟩,
    ⟨false,0⟩, ⟨false,34359738368⟩, ⟨false,68719476736⟩, ⟨false,103079215104⟩,
    ⟨false,137438953472⟩, ⟨false,171798691840⟩, ⟨false,206158430208⟩, ⟨false,240518168576⟩,
    ⟨false,274877906944⟩, ⟨false,309237645312⟩, ⟨false,343597383680⟩, ⟨false,377957122048⟩,
    ⟨false,412316860416⟩, ⟨false,446676598784⟩, ⟨false,481036337152⟩, ⟨false,515396075520⟩,
    ⟨false,549755813888⟩, ⟨false,584115552256⟩, ⟨false,618475290624⟩, ⟨false,652835028992⟩,
    ⟨false,687194767360⟩, ⟨false,721554505728⟩, ⟨false,755914244096⟩, ⟨false,790273982464⟩,
    ⟨false,824633720832⟩, ⟨false,858993459200⟩, ⟨false,893353197568⟩, ⟨false,927712935936⟩,
    ⟨false,962072674304⟩, ⟨false,996432412672⟩, ⟨false,1030792151040⟩,
    ⟨false,1065151889408⟩, ⟨false,1099511627776⟩]

private def midA : Iv := ⟨⟨false,7383353823065⟩,⟨false,7384984459306⟩⟩
private def halfA : Iv := ⟨⟨false,3667452980311⟩,⟨false,3667472752659⟩⟩
private def midB : Iv := ⟨⟨false,14851161655506⟩,⟨false,14852851030698⟩⟩
private def halfB : Iv := ⟨⟨false,3800354852125⟩,⟨false,3800393818738⟩⟩
private def midDiff : Iv := ⟨⟨true,7467866571393⟩,⟨true,7467807832439⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709541344880⟩,⟨true,3709508512033⟩⟩,
    ⟨⟨false,128646229403⟩,⟨false,128646274562⟩⟩, ⟨⟨false,443187322⟩,⟨false,443279303⟩⟩,
    ⟨⟨true,20165472⟩,⟨true,20164451⟩⟩, ⟨⟨true,491104⟩,⟨true,491013⟩⟩,
    ⟨⟨false,23646⟩,⟨false,23654⟩⟩, ⟨⟨false,536⟩,⟨false,540⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709509088871⟩,⟨false,3709540781869⟩⟩,
    ⟨⟨false,129437365916⟩,⟨false,129437715517⟩⟩, ⟨⟨false,826217648⟩,⟨false,826297324⟩⟩,
    ⟨⟨true,15638966⟩,⟨true,15638128⟩⟩, ⟨⟨true,778452⟩,⟨true,778395⟩⟩,
    ⟨⟨false,14858⟩,⟨false,14864⟩⟩, ⟨⟨false,821⟩,⟨false,824⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,948529913921⟩,⟨false,948687198312⟩⟩, [
        ⟨⟨false,944647484047⟩,⟨false,944808525545⟩⟩,
        ⟨⟨true,84103040875⟩,⟨true,84052297273⟩⟩, ⟨⟨false,7738131943⟩,⟨false,7748201335⟩⟩,
        ⟨⟨true,735874099⟩,⟨true,734251772⟩⟩, ⟨⟨false,71506325⟩,⟨false,71743290⟩⟩,
        ⟨⟨true,7150856⟩,⟨true,7118004⟩⟩, ⟨⟨false,721576⟩,⟨false,726014⟩⟩,
        ⟨⟨true,74862⟩,⟨true,74246⟩⟩, ⟨⟨false,7723⟩,⟨false,7830⟩⟩, ⟨⟨true,846⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,948529913921⟩,⟨false,948687198312⟩⟩,
        ⟨⟨true,84471623333⟩,⟨true,84420564355⟩⟩, ⟨⟨false,7774000556⟩,⟨false,7784138783⟩⟩,
        ⟨⟨true,739456285⟩,⟨true,737822689⟩⟩, ⟨⟨false,71868367⟩,⟨false,72106990⟩⟩,
        ⟨⟨true,7188348⟩,⟨true,7155271⟩⟩, ⟨⟨false,725460⟩,⟨false,729931⟩⟩,
        ⟨⟨true,75276⟩,⟨true,74655⟩⟩, ⟨⟨false,7765⟩,⟨false,7877⟩⟩, ⟨⟨true,853⟩,⟨true,796⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1627986028759⟩,⟨false,1628189772461⟩⟩, [
        ⟨⟨false,1623672695945⟩,⟨false,1623879822483⟩⟩,
        ⟨⟨true,105484229999⟩,⟨true,105401328171⟩⟩, ⟨⟨false,8598092180⟩,⟨false,8611684941⟩⟩,
        ⟨⟨true,774611233⟩,⟨true,772716596⟩⟩, ⟨⟨false,73328770⟩,⟨false,73585615⟩⟩,
        ⟨⟨true,7241837⟩,⟨true,7207547⟩⟩, ⟨⟨false,726072⟩,⟨false,730645⟩⟩,
        ⟨⟨true,75124⟩,⟨true,74459⟩⟩, ⟨⟨false,7716⟩,⟨false,7871⟩⟩, ⟨⟨true,878⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1627986028759⟩,⟨false,1628189772461⟩⟩,
        ⟨⟨true,105872161228⟩,⟨true,105788870015⟩⟩, ⟨⟨false,8634874180⟩,⟨false,8648542531⟩⟩,
        ⟨⟨true,778238840⟩,⟨true,776332407⟩⟩, ⟨⟨false,73693074⟩,⟨false,73951619⟩⟩,
        ⟨⟨true,7279448⟩,⟨true,7244929⟩⟩, ⟨⟨false,729963⟩,⟨false,734568⟩⟩,
        ⟨⟨true,75538⟩,⟨true,74868⟩⟩, ⟨⟨false,7758⟩,⟨false,7918⟩⟩, ⟨⟨true,885⟩,⟨true,780⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2063866598729⟩,⟨false,2064111192428⟩⟩, [
        ⟨⟨false,2059338847587⟩,⟨false,2059586911894⟩⟩,
        ⟨⟨true,93950785204⟩,⟨true,93846128830⟩⟩, ⟨⟨false,9025968964⟩,⟨false,9040889077⟩⟩,
        ⟨⟨true,756443249⟩,⟨true,754445639⟩⟩, ⟨⟨false,74158521⟩,⟨false,74422932⟩⟩,
        ⟨⟨true,7202199⟩,⟨true,7167342⟩⟩, ⟨⟨false,728008⟩,⟨false,732655⟩⟩,
        ⟨⟨true,75046⟩,⟨true,74332⟩⟩, ⟨⟨false,7703⟩,⟨false,7906⟩⟩, ⟨⟨true,894⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2063866598729⟩,⟨false,2064111192428⟩⟩,
        ⟨⟨true,94329584168⟩,⟨true,94224573496⟩⟩, ⟨⟨false,9063167014⟩,⟨false,9078164647⟩⟩,
        ⟨⟨true,760050964⟩,⟨true,758041399⟩⟩, ⟨⟨false,74523809⟩,⟨false,74789927⟩⟩,
        ⟨⟨true,7239762⟩,⟨true,7204674⟩⟩, ⟨⟨false,731901⟩,⟨false,736580⟩⟩,
        ⟨⟨true,75459⟩,⟨true,74741⟩⟩, ⟨⟨false,7745⟩,⟨false,7953⟩⟩, ⟨⟨true,901⟩,⟨true,748⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2314286225705⟩,⟨false,2314589986963⟩⟩, [
        ⟨⟨false,2308823030794⟩,⟨false,2309130911103⟩⟩,
        ⟨⟨true,72791718713⟩,⟨true,72672026666⟩⟩, ⟨⟨false,10891221439⟩,⟨false,10908054352⟩⟩,
        ⟨⟨true,586012301⟩,⟨true,583772912⟩⟩, ⟨⟨false,90235471⟩,⟨false,90536755⟩⟩,
        ⟨⟨true,5642986⟩,⟨true,5602806⟩⟩, ⟨⟨false,882812⟩,⟨false,888224⟩⟩,
        ⟨⟨true,59383⟩,⟨true,58541⟩⟩, ⟨⟨false,9297⟩,⟨false,9553⟩⟩, ⟨⟨true,749⟩,⟨true,552⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2314286225705⟩,⟨false,2314589986963⟩⟩,
        ⟨⟨true,73085030168⟩,⟨true,72965015910⟩⟩, ⟨⟨false,10936488975⟩,⟨false,10953394683⟩⟩,
        ⟨⟨true,588837517⟩,⟨true,586585361⟩⟩, ⟨⟨false,90678441⟩,⟨false,90981657⟩⟩,
        ⟨⟨true,5672682⟩,⟨true,5632236⟩⟩, ⟨⟨false,887515⟩,⟨false,892962⟩⟩,
        ⟨⟨true,59710⟩,⟨true,58863⟩⟩, ⟨⟨false,9349⟩,⟨false,9608⟩⟩, ⟨⟨true,755⟩,⟨true,554⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepA48 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA32 (grid.drop 48) = accA48 := by
    decide +kernel

private theorem integralA :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R BandAcc.zero (grid.drop 0) = accA48 :=
    joinBand grid 0 stepA0 <|
    joinBand grid 16 stepA16 <|
    joinBand grid 32 stepA32 <|
    stepA48

private def accB0 : BandAcc :=
    ⟨true, ⟨⟨false,1986338408558⟩,⟨false,1986994459334⟩⟩, [
        ⟨⟨false,1977733276416⟩,⟨false,1978384992754⟩⟩,
        ⟨⟨true,181532115137⟩,⟨true,181357113591⟩⟩,
        ⟨⟨false,17157314866⟩,⟨false,17188642905⟩⟩, ⟨⟨true,1672485797⟩,⟨true,1667663149⟩⟩,
        ⟨⟨false,165849023⟩,⟨false,166538052⟩⟩, ⟨⟨true,16906194⟩,⟨true,16811762⟩⟩,
        ⟨⟨false,1731317⟩,⟨false,1743956⟩⟩, ⟨⟨true,182316⟩,⟨true,180625⟩⟩,
        ⟨⟨false,19035⟩,⟨false,19287⟩⟩, ⟨⟨true,2077⟩,⟨true,2006⟩⟩,
        ⟨⟨false,194⟩,⟨false,245⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1986338408558⟩,⟨false,1986994459334⟩⟩,
        ⟨⟨true,182369904563⟩,⟨true,182193620695⟩⟩,
        ⟨⟨false,17240515246⟩,⟨false,17272071233⟩⟩, ⟨⟨true,1680955411⟩,⟨true,1676097958⟩⟩,
        ⟨⟨false,166717763⟩,⟨false,167411747⟩⟩, ⟨⟨true,16997518⟩,⟨true,16902415⟩⟩,
        ⟨⟨false,1740881⟩,⟨false,1753609⟩⟩, ⟨⟨true,183344⟩,⟨true,181646⟩⟩,
        ⟨⟨false,19147⟩,⟨false,19397⟩⟩, ⟨⟨true,2088⟩,⟨true,2019⟩⟩,
        ⟨⟨false,196⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2873230870005⟩,⟨false,2874135104697⟩⟩, [
        ⟨⟨false,2863985486529⟩,⟨false,2864884253076⟩⟩,
        ⟨⟨true,211919522986⟩,⟨true,211679910551⟩⟩,
        ⟨⟨false,18435080138⟩,⟨false,18472711352⟩⟩, ⟨⟨true,1731908996⟩,⟨true,1726599636⟩⟩,
        ⟨⟨false,168708349⟩,⟨false,169433001⟩⟩, ⟨⟨true,17052040⟩,⟨true,16955046⟩⟩,
        ⟨⟨false,1738647⟩,⟨false,1751499⟩⟩, ⟨⟨true,182734⟩,⟨true,180990⟩⟩,
        ⟨⟨false,19036⟩,⟨false,19336⟩⟩, ⟨⟨true,2109⟩,⟨true,1990⟩⟩,
        ⟨⟨false,178⟩,⟨false,277⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2873230870005⟩,⟨false,2874135104697⟩⟩,
        ⟨⟨true,212786992443⟩,⟨true,212545953598⟩⟩,
        ⟨⟨false,18519713787⟩,⟨false,18557585406⟩⟩, ⟨⟨true,1740451420⟩,⟨true,1735106299⟩⟩,
        ⟨⟨false,169580775⟩,⟨false,170310452⟩⟩, ⟨⟨true,17143561⟩,⟨true,17045891⟩⟩,
        ⟨⟨false,1748221⟩,⟨false,1761162⟩⟩, ⟨⟨true,183763⟩,⟨true,182011⟩⟩,
        ⟨⟨false,19148⟩,⟨false,19446⟩⟩, ⟨⟨true,2120⟩,⟨true,2003⟩⟩,
        ⟨⟨false,180⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3225013553143⟩,⟨false,3226036209316⟩⟩, [
        ⟨⟨false,3215618129655⟩,⟨false,3216635484193⟩⟩,
        ⟨⟨true,203489219073⟩,⟨true,203227249077⟩⟩,
        ⟨⟨false,18734353647⟩,⟨false,18772985275⟩⟩, ⟨⟨true,1719520856⟩,⟨true,1714145757⟩⟩,
        ⟨⟨false,169265077⟩,⟨false,169994558⟩⟩, ⟨⟨true,17025733⟩,⟨true,16928360⟩⟩,
        ⟨⟨false,1739916⟩,⟨false,1752834⟩⟩, ⟨⟨true,182688⟩,⟨true,180896⟩⟩,
        ⟨⟨false,19021⟩,⟨false,19369⟩⟩, ⟨⟨true,2125⟩,⟨true,1958⟩⟩,
        ⟨⟨false,162⟩,⟨false,309⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3225013553143⟩,⟨false,3226036209316⟩⟩,
        ⟨⟨true,204350464334⟩,⟨true,204087088695⟩⟩,
        ⟨⟨false,18819267372⟩,⟨false,18858138721⟩⟩, ⟨⟨true,1728050064⟩,⟨true,1722639122⟩⟩,
        ⟨⟨false,170138153⟩,⟨false,170872662⟩⟩, ⟨⟨true,17117221⟩,⟨true,17019172⟩⟩,
        ⟨⟨false,1749492⟩,⟨false,1762499⟩⟩, ⟨⟨true,183717⟩,⟨true,181917⟩⟩,
        ⟨⟨false,19133⟩,⟨false,19479⟩⟩, ⟨⟨true,2136⟩,⟨true,1971⟩⟩,
        ⟨⟨false,164⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3348964615754⟩,⟨false,3350053984103⟩⟩, [
        ⟨⟨false,3339125508613⟩,⟨false,3340209962962⟩⟩,
        ⟨⟨true,193241756138⟩,⟨true,192972363474⟩⟩,
        ⟨⟨false,19618925210⟩,⟨false,19658679136⟩⟩, ⟨⟨true,1640184830⟩,⟨true,1634684725⟩⟩,
        ⟨⟨false,176633878⟩,⟨false,177378646⟩⟩, ⟨⟨true,16319885⟩,⟨true,16220337⟩⟩,
        ⟨⟨false,1809340⟩,⟨false,1822588⟩⟩, ⟨⟨true,175720⟩,⟨true,173854⟩⟩,
        ⟨⟨false,19714⟩,⟨false,20111⟩⟩, ⟨⟨true,2073⟩,⟨true,1858⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3348964615754⟩,⟨false,3350053984103⟩⟩,
        ⟨⟨true,194063211128⟩,⟨true,193792417822⟩⟩,
        ⟨⟨false,19707536129⟩,⟨false,19747529257⟩⟩, ⟨⟨true,1648359676⟩,⟨true,1642823760⟩⟩,
        ⟨⟨false,177541823⟩,⟨false,178291653⟩⟩, ⟨⟨true,16407867⟩,⟨true,16307630⟩⟩,
        ⟨⟨false,1819277⟩,⟨false,1832614⟩⟩, ⟨⟨true,176709⟩,⟨true,174836⟩⟩,
        ⟨⟨false,19832⟩,⟨false,20227⟩⟩, ⟨⟨true,2084⟩,⟨true,1871⟩⟩,
        ⟨⟨false,152⟩,⟨false,346⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
        ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩]⟩

private theorem stepB48 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB32 (grid.drop 48) = accB48 := by
    decide +kernel

private theorem integralB :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R BandAcc.zero (grid.drop 0) = accB48 :=
    joinBand grid 0 stepB0 <|
    joinBand grid 16 stepB16 <|
    joinBand grid 32 stepB32 <|
    stepB48

theorem enclosed {θ : ℝ}
        (hz : (⟨⟨false,498216206336⟩,⟨false,506806140928⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,498216206336⟩,⟨false,506806140928⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z56B0
