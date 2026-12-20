import Discharge.CalEarly.P1Z27D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z27B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z27D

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

private def midA : Iv := ⟨⟨false,7217073657718⟩,⟨false,7220334661830⟩⟩
private def halfA : Iv := ⟨⟨false,3665458748659⟩,⟨false,3665498158077⟩⟩
private def midB : Iv := ⟨⟨false,14678933639781⟩,⟨false,14682311860699⟩⟩
private def halfB : Iv := ⟨⟨false,3796401233402⟩,⟨false,3796479040797⟩⟩
private def midDiff : Iv := ⟨⟨true,7461977198872⟩,⟨true,7461859982063⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3706360349361⟩,⟨true,3706297775417⟩⟩,
    ⟨⟨false,128641814804⟩,⟨false,128641904000⟩⟩, ⟨⟨false,433826694⟩,⟨false,434010554⟩⟩,
    ⟨⟨true,20268421⟩,⟨true,20266389⟩⟩, ⟨⟨true,482488⟩,⟨true,482311⟩⟩,
    ⟨⟨false,23876⟩,⟨false,23885⟩⟩, ⟨⟨false,528⟩,⟨false,531⟩⟩, ⟨⟨true,16⟩,⟨true,14⟩⟩,
    ⟨⟨true,1⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3706296279983⟩,⟨false,3706361900120⟩⟩,
    ⟨⟨false,129402191541⟩,⟨false,129402887849⟩⟩, ⟨⟨false,818103185⟩,⟨false,818262473⟩⟩,
    ⟨⟨true,15722672⟩,⟨true,15721009⟩⟩, ⟨⟨true,773251⟩,⟨true,773143⟩⟩,
    ⟨⟨false,14997⟩,⟨false,15004⟩⟩, ⟨⟨false,813⟩,⟨false,817⟩⟩, ⟨⟨true,10⟩,⟨true,8⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,933864473428⟩,⟨false,934164655503⟩⟩, [
        ⟨⟨false,930046154485⟩,⟨false,930351613417⟩⟩,
        ⟨⟨true,82769617106⟩,⟨true,82681550449⟩⟩, ⟨⟨false,7605950080⟩,⟨false,7621539362⟩⟩,
        ⟨⟨true,723531159⟩,⟨true,721202299⟩⟩, ⟨⟨false,70191739⟩,⟨false,70514164⟩⟩,
        ⟨⟨true,7026218⟩,⟨true,6983293⟩⟩, ⟨⟨false,707573⟩,⟨false,713181⟩⟩,
        ⟨⟨true,73520⟩,⟨true,72776⟩⟩, ⟨⟨false,7567⟩,⟨false,7691⟩⟩, ⟨⟨true,829⟩,⟨true,778⟩⟩,
        ⟨⟨false,63⟩,⟨false,111⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩], [
        ⟨⟨false,933864473428⟩,⟨false,934164655503⟩⟩,
        ⟨⟨true,83131809162⟩,⟨true,83043478941⟩⟩, ⟨⟨false,7641178867⟩,⟨false,7656841375⟩⟩,
        ⟨⟨true,727048987⟩,⟨true,724707537⟩⟩, ⟨⟨false,70546945⟩,⟨false,70871243⟩⟩,
        ⟨⟨true,7063023⟩,⟨true,7019833⟩⟩, ⟨⟨false,711381⟩,⟨false,717024⟩⟩,
        ⟨⟨true,73929⟩,⟨true,73174⟩⟩, ⟨⟨false,7608⟩,⟨false,7732⟩⟩, ⟨⟨true,833⟩,⟨true,781⟩⟩,
        ⟨⟨false,63⟩,⟨false,112⟩⟩, ⟨⟨true,38⟩,⟨false,11⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1609614040967⟩,⟨false,1609995044473⟩⟩, [
        ⟨⟨false,1605368223015⟩,⟨false,1605754919324⟩⟩,
        ⟨⟨true,103996650652⟩,⟨true,103857110506⟩⟩, ⟨⟨false,8457730264⟩,⟨false,8478016542⟩⟩,
        ⟨⟨true,761931202⟩,⟨true,759260694⟩⟩, ⟨⟨false,71993300⟩,⟨false,72339657⟩⟩,
        ⟨⟨true,7116337⟩,⟨true,7071736⟩⟩, ⟨⟨false,712008⟩,⟨false,717768⟩⟩,
        ⟨⟨true,73781⟩,⟨true,72987⟩⟩, ⟨⟨false,7560⟩,⟨false,7732⟩⟩, ⟨⟨true,861⟩,⟨true,762⟩⟩,
        ⟨⟨false,47⟩,⟨false,143⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1609614040967⟩,⟨false,1609995044473⟩⟩,
        ⟨⟨true,104377999734⟩,⟨true,104238133443⟩⟩, ⟨⟨false,8493863024⟩,⟨false,8514229237⟩⟩,
        ⟨⟨true,765493971⟩,⟨true,762810325⟩⟩, ⟨⟨false,72350742⟩,⟨false,72699013⟩⟩,
        ⟨⟨true,7153259⟩,⟨true,7108393⟩⟩, ⟨⟨false,715822⟩,⟨false,721617⟩⟩,
        ⟨⟨true,74190⟩,⟨true,73385⟩⟩, ⟨⟨false,7601⟩,⟨false,7773⟩⟩, ⟨⟨true,865⟩,⟨true,765⟩⟩,
        ⟨⟨false,47⟩,⟨false,144⟩⟩, ⟨⟨true,70⟩,⟨false,27⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2047553375556⟩,⟨false,2047994420981⟩⟩, [
        ⟨⟨false,2043091141257⟩,⟨false,2043538264248⟩⟩,
        ⟨⟨true,92384125981⟩,⟨true,92210222112⟩⟩, ⟨⟨false,8888965500⟩,⟨false,8911256212⟩⟩,
        ⟨⟨true,743609368⟩,⟨true,740798063⟩⟩, ⟨⟨false,72830433⟩,⟨false,73186508⟩⟩,
        ⟨⟨true,7076337⟩,⟨true,7031041⟩⟩, ⟨⟨false,713962⟩,⟨false,719805⟩⟩,
        ⟨⟨true,73701⟩,⟨true,72859⟩⟩, ⟨⟨false,7547⟩,⟨false,7767⟩⟩, ⟨⟨true,877⟩,⟨true,730⟩⟩,
        ⟨⟨false,31⟩,⟨false,175⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2047553375556⟩,⟨false,2047994420981⟩⟩,
        ⟨⟨true,92756253595⟩,⟨true,92582064232⟩⟩, ⟨⟨false,8925518508⟩,⟨false,8947891148⟩⟩,
        ⟨⟨true,747152036⟩,⟨true,744327425⟩⟩, ⟨⟨false,73188866⟩,⟨false,73546869⟩⟩,
        ⟨⟨true,7113207⟩,⟨true,7067647⟩⟩, ⟨⟨false,717778⟩,⟨false,723657⟩⟩,
        ⟨⟨true,74110⟩,⟨true,73257⟩⟩, ⟨⟨false,7588⟩,⟨false,7808⟩⟩, ⟨⟨true,881⟩,⟨true,733⟩⟩,
        ⟨⟨false,31⟩,⟨false,176⟩⟩, ⟨⟨true,86⟩,⟨false,59⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2301747150315⟩,⟨false,2302284839834⟩⟩, [
        ⟨⟨false,2296333785880⟩,⟨false,2296878638098⟩⟩,
        ⟨⟨true,70894503024⟩,⟨true,70695130103⟩⟩, ⟨⟨false,10784336353⟩,⟨false,10810033230⟩⟩,
        ⟨⟨true,570347849⟩,⟨true,567106860⟩⟩, ⟨⟨false,89180733⟩,⟨false,89596110⟩⟩,
        ⟨⟨true,5490106⟩,⟨true,5436870⟩⟩, ⟨⟨false,871487⟩,⟨false,878395⟩⟩,
        ⟨⟨true,57761⟩,⟨true,56754⟩⟩, ⟨⟨false,9170⟩,⟨false,9446⟩⟩, ⟨⟨true,730⟩,⟨true,534⟩⟩,
        ⟨⟨false,28⟩,⟨false,220⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2301747150315⟩,⟨false,2302284839834⟩⟩,
        ⟨⟨true,71179671096⟩,⟨true,70980057290⟩⟩, ⟨⟨false,10829100870⟩,⟨false,10854876181⟩⟩,
        ⟨⟨true,573094007⟩,⟨true,569838521⟩⟩, ⟨⟨false,89618267⟩,⟨false,90035847⟩⟩,
        ⟨⟨true,5518964⟩,⟨true,5465424⟩⟩, ⟨⟨false,876129⟩,⟨false,883081⟩⟩,
        ⟨⟨true,58082⟩,⟨true,57066⟩⟩, ⟨⟨false,9220⟩,⟨false,9497⟩⟩, ⟨⟨true,734⟩,⟨true,536⟩⟩,
        ⟨⟨false,28⟩,⟨false,221⟩⟩, ⟨⟨true,102⟩,⟨false,91⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1950725412079⟩,⟨false,1951709840540⟩⟩, [
        ⟨⟨false,1942282593708⟩,⟨false,1943266818424⟩⟩,
        ⟨⟨true,178220409262⟩,⟨true,177956343305⟩⟩,
        ⟨⟨false,16822633440⟩,⟨false,16867486388⟩⟩, ⟨⟨true,1640597389⟩,⟨true,1633999108⟩⟩,
        ⟨⟨false,162400204⟩,⟨false,163308977⟩⟩, ⟨⟨true,16573860⟩,⟨true,16452990⟩⟩,
        ⟨⟨false,1693519⟩,⟨false,1709288⟩⟩, ⟨⟨true,178659⟩,⟨true,176602⟩⟩,
        ⟨⟨false,18604⟩,⟨false,18897⟩⟩, ⟨⟨true,2035⟩,⟨true,1960⟩⟩,
        ⟨⟨false,190⟩,⟨false,242⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1950725412079⟩,⟨false,1951709840540⟩⟩,
        ⟨⟨true,179041696702⟩,⟨true,178776488834⟩⟩,
        ⟨⟨false,16904154666⟩,⟨false,16949245721⟩⟩, ⟨⟨true,1648895401⟩,⟨true,1642258990⟩⟩,
        ⟨⟨false,163250492⟩,⟨false,164164785⟩⟩, ⟨⟨true,16663299⟩,⟨true,16541679⟩⟩,
        ⟨⟨false,1702869⟩,⟨false,1718743⟩⟩, ⟨⟨true,179669⟩,⟨true,177596⟩⟩,
        ⟨⟨false,18708⟩,⟨false,19005⟩⟩, ⟨⟨true,2046⟩,⟨true,1971⟩⟩,
        ⟨⟨false,191⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,33⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2831716241049⟩,⟨false,2832999242515⟩⟩, [
        ⟨⟨false,2822638549553⟩,⟨false,2823921114934⟩⟩,
        ⟨⟨true,208372794510⟩,⟨true,208015380422⟩⟩,
        ⟨⟨false,18087800522⟩,⟨false,18140852443⟩⟩, ⟨⟨true,1699507378⟩,⟨true,1692305136⟩⟩,
        ⟨⟨false,165226998⟩,⟨false,166178489⟩⟩, ⟨⟨true,16718413⟩,⟨true,16594561⟩⟩,
        ⟨⟨false,1700755⟩,⟨false,1716763⟩⟩, ⟨⟨true,179074⟩,⟨true,176961⟩⟩,
        ⟨⟨false,18605⟩,⟨false,18946⟩⟩, ⟨⟨true,2067⟩,⟨true,1944⟩⟩,
        ⟨⟨false,174⟩,⟨false,274⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2831716241049⟩,⟨false,2832999242515⟩⟩,
        ⟨⟨true,209223466242⟩,⟨true,208864785326⟩⟩,
        ⟨⟨false,18170740533⟩,⟨false,18224042977⟩⟩, ⟨⟨true,1707877472⟩,⟨true,1700636095⟩⟩,
        ⟨⟨false,166080930⟩,⟨false,167038013⟩⟩, ⟨⟨true,16808047⟩,⟨true,16683440⟩⟩,
        ⟨⟨false,1710116⟩,⟨false,1726229⟩⟩, ⟨⟨true,180084⟩,⟨true,177957⟩⟩,
        ⟨⟨false,18709⟩,⟨false,19054⟩⟩, ⟨⟨true,2078⟩,⟨true,1955⟩⟩,
        ⟨⟨false,175⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,65⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3185238758470⟩,⟨false,3186655317552⟩⟩, [
        ⟨⟨false,3176009784285⟩,⟨false,3177426323383⟩⟩,
        ⟨⟨true,199891851448⟩,⟨true,199500517141⟩⟩,
        ⟨⟨false,18389030603⟩,⟨false,18443639252⟩⟩, ⟨⟨true,1687038071⟩,⟨true,1679740156⟩⟩,
        ⟨⟨false,165787249⟩,⟨false,166745222⟩⟩, ⟨⟨true,16691947⟩,⟨true,16567629⟩⟩,
        ⟨⟨false,1702032⟩,⟨false,1718107⟩⟩, ⟨⟨true,179028⟩,⟨true,176867⟩⟩,
        ⟨⟨false,18590⟩,⟨false,18979⟩⟩, ⟨⟨true,2083⟩,⟨true,1912⟩⟩,
        ⟨⟨false,158⟩,⟨false,306⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3185238758470⟩,⟨false,3186655317552⟩⟩,
        ⟨⟨true,200736248719⟩,⟨true,200343672716⟩⟩,
        ⟨⟨false,18472252771⟩,⟨false,18527111450⟩⟩, ⟨⟨true,1695394858⟩,⟨true,1688057709⟩⟩,
        ⟨⟨false,166641832⟩,⟨false,167605403⟩⟩, ⟨⟨true,16781548⟩,⟨true,16656473⟩⟩,
        ⟨⟨false,1711394⟩,⟨false,1727577⟩⟩, ⟨⟨true,180038⟩,⟨true,177863⟩⟩,
        ⟨⟨false,18694⟩,⟨false,19087⟩⟩, ⟨⟨true,2094⟩,⟨true,1923⟩⟩,
        ⟨⟨false,159⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,97⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3311279821874⟩,⟨false,3312783944675⟩⟩, [
        ⟨⟨false,3301599313077⟩,⟨false,3303104052662⟩⟩,
        ⟨⟨true,189471193191⟩,⟨true,189066568321⟩⟩,
        ⟨⟨false,19288608219⟩,⟨false,19345167277⟩⟩, ⟨⟨true,1606352874⟩,⟨true,1598828967⟩⟩,
        ⟨⟨false,173281301⟩,⟨false,174266356⟩⟩, ⟨⟨true,15974153⟩,⟨true,15846298⟩⟩,
        ⟨⟨false,1772623⟩,⟨false,1789183⟩⟩, ⟨⟨true,171940⟩,⟨true,169690⟩⟩,
        ⟨⟨false,19296⟩,⟨false,19738⟩⟩, ⟨⟨true,2030⟩,⟨true,1811⟩⟩,
        ⟨⟨false,146⟩,⟨false,342⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3311279821874⟩,⟨false,3312783944675⟩⟩,
        ⟨⟨true,190275095554⟩,⟨true,189869240480⟩⟩,
        ⟨⟨false,19375592964⟩,⟨false,19432402218⟩⟩, ⟨⟨true,1614349060⟩,⟨true,1606785772⟩⟩,
        ⟨⟨false,174171355⟩,⟨false,175162081⟩⟩, ⟨⟨true,16060185⟩,⟨true,15931562⟩⟩,
        ⟨⟨false,1782348⟩,⟨false,1799020⟩⟩, ⟨⟨true,172913⟩,⟨true,170648⟩⟩,
        ⟨⟨false,19404⟩,⟨false,19849⟩⟩, ⟨⟨true,2040⟩,⟨true,1821⟩⟩,
        ⟨⟨false,147⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,129⟩⟩,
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
        (hz : (⟨⟨true,377957122048⟩,⟨true,360777252864⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨true,377957122048⟩,⟨true,360777252864⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z27B0
