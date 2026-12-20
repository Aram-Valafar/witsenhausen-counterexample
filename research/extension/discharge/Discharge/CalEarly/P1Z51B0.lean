import Discharge.CalEarly.P1Z51D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z51B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z51D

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

private def midA : Iv := ⟨⟨false,7367047937310⟩,⟨false,7368678486982⟩⟩
private def halfA : Iv := ⟨⟨false,3667255497354⟩,⟨false,3667275226064⟩⟩
private def midB : Iv := ⟨⟨false,14834268847531⟩,⟨false,14835958051926⟩⟩
private def halfB : Iv := ⟨⟨false,3799965412862⟩,⟨false,3800004338885⟩⟩
private def midDiff : Iv := ⟨⟨true,7467279564946⟩,⟨true,7467220910218⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3709224445098⟩,⟨true,3709191846780⟩⟩,
    ⟨⟨false,128645780329⟩,⟨false,128645825131⟩⟩, ⟨⟨false,442271042⟩,⟨false,442362994⟩⟩,
    ⟨⟨true,20175607⟩,⟨true,20174588⟩⟩, ⟨⟨true,490257⟩,⟨true,490165⟩⟩,
    ⟨⟨false,23669⟩,⟨false,23676⟩⟩, ⟨⟨false,535⟩,⟨false,539⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3709192327411⟩,⟨false,3709223978293⟩⟩,
    ⟨⟨false,129433875359⟩,⟨false,129434224029⟩⟩, ⟨⟨false,825422891⟩,⟨false,825502548⟩⟩,
    ⟨⟨true,15647106⟩,⟨true,15646269⟩⟩, ⟨⟨true,777938⟩,⟨true,777881⟩⟩,
    ⟨⟨false,14872⟩,⟨false,14877⟩⟩, ⟨⟨false,820⟩,⟨false,823⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,947080463478⟩,⟨false,947237634239⟩⟩, [
        ⟨⟨false,943204377111⟩,⟨false,943365277522⟩⟩,
        ⟨⟨true,83969845701⟩,⟨true,83919436159⟩⟩, ⟨⟨false,7725532968⟩,⟨false,7735542500⟩⟩,
        ⟨⟨true,734639943⟩,⟨true,733026253⟩⟩, ⟨⟨false,71384524⟩,⟨false,71620335⟩⟩,
        ⟨⟨true,7138385⟩,⟨true,7105680⟩⟩, ⟨⟨false,720311⟩,⟨false,724730⟩⟩,
        ⟨⟨true,74729⟩,⟨true,74114⟩⟩, ⟨⟨false,7707⟩,⟨false,7815⟩⟩, ⟨⟨true,841⟩,⟨true,790⟩⟩,
        ⟨⟨false,64⟩,⟨false,114⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,947080463478⟩,⟨false,947237634239⟩⟩,
        ⟨⟨true,84337811593⟩,⟨true,84287086863⟩⟩, ⟨⟨false,7761340320⟩,⟨false,7771418514⟩⟩,
        ⟨⟨true,738215895⟩,⟨true,736590969⟩⟩, ⟨⟨false,71745930⟩,⟨false,71983395⟩⟩,
        ⟨⟨true,7175811⟩,⟨true,7142879⟩⟩, ⟨⟨false,724188⟩,⟨false,728640⟩⟩,
        ⟨⟨true,75144⟩,⟨true,74521⟩⟩, ⟨⟨false,7750⟩,⟨false,7859⟩⟩, ⟨⟨true,849⟩,⟨true,795⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1626171714770⟩,⟨false,1626375133470⟩⟩, [
        ⟨⟨false,1621865062732⟩,⟨false,1622071854835⟩⟩,
        ⟨⟨true,105335674444⟩,⟨true,105253301367⟩⟩, ⟨⟨false,8584807737⟩,⟨false,8598327253⟩⟩,
        ⟨⟨true,773343421⟩,⟨true,771458300⟩⟩, ⟨⟨false,73205343⟩,⟨false,73460979⟩⟩,
        ⟨⟨true,7229279⟩,⟨true,7195142⟩⟩, ⟨⟨false,724803⟩,⟨false,729355⟩⟩,
        ⟨⟨true,74991⟩,⟨true,74327⟩⟩, ⟨⟨false,7700⟩,⟨false,7856⟩⟩, ⟨⟨true,873⟩,⟨true,774⟩⟩,
        ⟨⟨false,48⟩,⟨false,146⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1626171714770⟩,⟨false,1626375133470⟩⟩,
        ⟨⟨true,105722972481⟩,⟨true,105640210221⟩⟩, ⟨⟨false,8621527654⟩,⟨false,8635122573⟩⟩,
        ⟨⟨true,776964753⟩,⟨true,775067874⟩⟩, ⟨⟨false,73569011⟩,⟨false,73826339⟩⟩,
        ⟨⟨true,7266826⟩,⟨true,7232455⟩⟩, ⟨⟨false,728686⟩,⟨false,733273⟩⟩,
        ⟨⟨true,75406⟩,⟨true,74734⟩⟩, ⟨⟨false,7743⟩,⟨false,7900⟩⟩, ⟨⟨true,881⟩,⟨true,779⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2062255725105⟩,⟨false,2062499866959⟩⟩, [
        ⟨⟨false,2057734490735⟩,⟨false,2057982091006⟩⟩,
        ⟨⟨true,93794403171⟩,⟨true,93690372336⟩⟩, ⟨⟨false,9013016942⟩,⟨false,9027860139⟩⟩,
        ⟨⟨true,755160203⟩,⟨true,753172282⟩⟩, ⟨⟨false,74035828⟩,⟨false,74299018⟩⟩,
        ⟨⟨true,7189605⟩,⟨true,7154902⟩⟩, ⟨⟨false,726740⟩,⟨false,731367⟩⟩,
        ⟨⟨true,74913⟩,⟨true,74200⟩⟩, ⟨⟨false,7687⟩,⟨false,7891⟩⟩, ⟨⟨true,889⟩,⟨true,742⟩⟩,
        ⟨⟨false,32⟩,⟨false,178⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2062255725105⟩,⟨false,2062499866959⟩⟩,
        ⟨⟨true,94172561368⟩,⟨true,94068176431⟩⟩, ⟨⟨false,9050153269⟩,⟨false,9065073803⟩⟩,
        ⟨⟨true,758761624⟩,⟨true,756761788⟩⟩, ⟨⟨false,74400478⟩,⟨false,74665369⟩⟩,
        ⟨⟨true,7227106⟩,⟨true,7192162⟩⟩, ⟨⟨false,730627⟩,⟨false,735289⟩⟩,
        ⟨⟨true,75327⟩,⟨true,74607⟩⟩, ⟨⟨false,7730⟩,⟨false,7935⟩⟩, ⟨⟨true,897⟩,⟨true,747⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2313046806172⟩,⟨false,2313350093169⟩⟩, [
        ⟨⟨false,2307588646061⟩,⟨false,2307896035902⟩⟩,
        ⟨⟨true,72602797261⟩,⟨true,72483764781⟩⟩, ⟨⟨false,10881234260⟩,⟨false,10897983023⟩⟩,
        ⟨⟨true,584450605⟩,⟨true,582221684⟩⟩, ⟨⟨false,90139689⟩,⟨false,90439680⟩⟩,
        ⟨⟨true,5627732⟩,⟨true,5587711⟩⟩, ⟨⟨false,881813⟩,⟨false,887201⟩⟩,
        ⟨⟨true,59223⟩,⟨true,58382⟩⟩, ⟨⟨false,9285⟩,⟨false,9542⟩⟩, ⟨⟨true,744⟩,⟨true,549⟩⟩,
        ⟨⟨false,28⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2313046806172⟩,⟨false,2313350093169⟩⟩,
        ⟨⟨true,72895328526⟩,⟨true,72775973947⟩⟩, ⟨⟨false,10926453558⟩,⟨false,10943274908⟩⟩,
        ⟨⟨true,587268197⟩,⟨true,585026543⟩⟩, ⟨⟨false,90582160⟩,⟨false,90884071⟩⟩,
        ⟨⟨true,5657352⟩,⟨true,5617056⟩⟩, ⟨⟨false,886512⟩,⟨false,891939⟩⟩,
        ⟨⟨true,59553⟩,⟨true,58702⟩⟩, ⟨⟨false,9336⟩,⟨false,9592⟩⟩, ⟨⟨true,751⟩,⟨true,553⟩⟩,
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
    ⟨true, ⟨⟨false,1982812119362⟩,⟨false,1983465751518⟩⟩, [
        ⟨⟨false,1974223605301⟩,⟨false,1974872916173⟩⟩,
        ⟨⟨true,181194951587⟩,⟨true,181020545367⟩⟩,
        ⟨⟨false,17124201186⟩,⟨false,17155429312⟩⟩, ⟨⟨true,1669141109⟩,⟨true,1664333223⟩⟩,
        ⟨⟨false,165507962⟩,⟨false,166194935⟩⟩, ⟨⟨true,16870444⟩,⟨true,16776290⟩⟩,
        ⟨⟨false,1727583⟩,⟨false,1740181⟩⟩, ⟨⟨true,181914⟩,⟨true,180227⟩⟩,
        ⟨⟨false,18994⟩,⟨false,19242⟩⟩, ⟨⟨true,2071⟩,⟨true,2001⟩⟩,
        ⟨⟨false,194⟩,⟨false,244⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1982812119362⟩,⟨false,1983465751518⟩⟩,
        ⟨⟨true,182031066078⟩,⟨true,181855381185⟩⟩,
        ⟨⟨false,17207230369⟩,⟨false,17238685807⟩⟩, ⟨⟨true,1677592822⟩,⟨true,1672750225⟩⟩,
        ⟨⟨false,166374828⟩,⟨false,167066736⟩⟩, ⟨⟨true,16961571⟩,⟨true,16866744⟩⟩,
        ⟨⟨false,1737119⟩,⟨false,1749818⟩⟩, ⟨⟨true,182941⟩,⟨true,181243⟩⟩,
        ⟨⟨false,19102⟩,⟨false,19353⟩⟩, ⟨⟨true,2083⟩,⟨true,2013⟩⟩,
        ⟨⟨false,196⟩,⟨false,246⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2869122894713⟩,⟨false,2870023932171⟩⟩, [
        ⟨⟨false,2859894749322⟩,⟨false,2860790333003⟩⟩,
        ⟨⟨true,211556328825⟩,⟨true,211317452670⟩⟩,
        ⟨⟨false,18400731741⟩,⟨false,18438251647⟩⟩, ⟨⟨true,1728501769⟩,⟨true,1723208015⟩⟩,
        ⟨⟨false,168364109⟩,⟨false,169086646⟩⟩, ⟨⟨true,17016119⟩,⟨true,16919406⟩⟩,
        ⟨⟨false,1734903⟩,⟨false,1747713⟩⟩, ⟨⟨true,182332⟩,⟨true,180591⟩⟩,
        ⟨⟨false,18995⟩,⟨false,19291⟩⟩, ⟨⟨true,2103⟩,⟨true,1985⟩⟩,
        ⟨⟨false,178⟩,⟨false,276⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2869122894713⟩,⟨false,2870023932171⟩⟩,
        ⟨⟨true,212422092161⟩,⟨true,212181793454⟩⟩,
        ⟨⟨false,18485192598⟩,⟨false,18522952254⟩⟩, ⟨⟨true,1737026203⟩,⟨true,1731696786⟩⟩,
        ⟨⟨false,169234658⟩,⟨false,169962195⟩⟩, ⟨⟨true,17107443⟩,⟨true,17010051⟩⟩,
        ⟨⟨false,1744449⟩,⟨false,1757362⟩⟩, ⟨⟨true,183359⟩,⟨true,181608⟩⟩,
        ⟨⟨false,19103⟩,⟨false,19402⟩⟩, ⟨⟨true,2115⟩,⟨true,1997⟩⟩,
        ⟨⟨false,180⟩,⟨false,278⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3221077578007⟩,⟨false,3222096821322⟩⟩, [
        ⟨⟨false,3211699271184⟩,⟨false,3212713226773⟩⟩,
        ⟨⟨true,203119979714⟩,⟨true,202858760618⟩⟩,
        ⟨⟨false,18700248587⟩,⟨false,18738768583⟩⟩, ⟨⟨true,1716102943⟩,⟨true,1710743421⟩⟩,
        ⟨⟨false,168921336⟩,⟨false,169648699⟩⟩, ⟨⟨true,16989788⟩,⟨true,16892696⟩⟩,
        ⟨⟨false,1736173⟩,⟨false,1749048⟩⟩, ⟨⟨true,182286⟩,⟨true,180497⟩⟩,
        ⟨⟨false,18980⟩,⟨false,19324⟩⟩, ⟨⟨true,2119⟩,⟨true,1953⟩⟩,
        ⟨⟨false,162⟩,⟨false,308⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3221077578007⟩,⟨false,3222096821322⟩⟩,
        ⟨⟨true,203979513487⟩,⟨true,203716892626⟩⟩,
        ⟨⟨false,18784989772⟩,⟨false,18823748828⟩⟩, ⟨⟨true,1724614154⟩,⟨true,1719218882⟩⟩,
        ⟨⟨false,169792533⟩,⟨false,170524905⟩⟩, ⟨⟨true,17081081⟩,⟨true,16983309⟩⟩,
        ⟨⟨false,1745722⟩,⟨false,1758699⟩⟩, ⟨⟨true,183313⟩,⟨true,181514⟩⟩,
        ⟨⟨false,19088⟩,⟨false,19435⟩⟩, ⟨⟨true,2131⟩,⟨true,1965⟩⟩,
        ⟨⟨false,164⟩,⟨false,310⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3345234311282⟩,⟨false,3346320260982⟩⟩, [
        ⟨⟨false,3335411550193⟩,⟨false,3336492599931⟩⟩,
        ⟨⟨true,192855107039⟩,⟨true,192586457516⟩⟩,
        ⟨⟨false,19586357586⟩,⟨false,19626000556⟩⟩, ⟨⟨true,1636626280⟩,⟨true,1631141692⟩⟩,
        ⟨⟨false,176303405⟩,⟨false,177046066⟩⟩, ⟨⟨true,16282653⟩,⟨true,16183385⟩⟩,
        ⟨⟨false,1805724⟩,⟨false,1818927⟩⟩, ⟨⟨true,175306⟩,⟨true,173441⟩⟩,
        ⟨⟨false,19674⟩,⟨false,20070⟩⟩, ⟨⟨true,2067⟩,⟨true,1853⟩⟩,
        ⟨⟨false,149⟩,⟨false,344⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3345234311282⟩,⟨false,3346320260982⟩⟩,
        ⟨⟨true,193674780199⟩,⟨true,193404733609⟩⟩,
        ⟨⟨false,19674802616⟩,⟨false,19714684127⟩⟩, ⟨⟨true,1644782485⟩,⟨true,1639262180⟩⟩,
        ⟨⟨false,177209531⟩,⟨false,177957241⟩⟩, ⟨⟨true,16370434⟩,⟨true,16270472⟩⟩,
        ⟨⟨false,1815634⟩,⟨false,1828942⟩⟩, ⟨⟨true,176293⟩,⟨true,174420⟩⟩,
        ⟨⟨false,19788⟩,⟨false,20184⟩⟩, ⟨⟨true,2079⟩,⟨true,1865⟩⟩,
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
        (hz : (⟨⟨false,412316860416⟩,⟨false,420906795008⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,412316860416⟩,⟨false,420906795008⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z51B0
