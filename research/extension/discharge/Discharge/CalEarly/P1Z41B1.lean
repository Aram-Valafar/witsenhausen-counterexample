import Discharge.CalEarly.P1Z41D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z41B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z41D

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

private def midA : Iv := ⟨⟨false,7311614400048⟩,⟨false,7314874919383⟩⟩
private def halfA : Iv := ⟨⟨false,3666587318233⟩,⟨false,3666626483297⟩⟩
private def midB : Iv := ⟨⟨false,14776846065632⟩,⟨false,14780223330198⟩⟩
private def halfB : Iv := ⟨⟨false,3798644347346⟩,⟨false,3798721927522⟩⟩
private def midDiff : Iv := ⟨⟨true,7465348410817⟩,⟨true,7465231665581⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3708181762113⟩,⟨true,3708118178430⟩⟩,
    ⟨⟨false,128644280612⟩,⟨false,128644367798⟩⟩, ⟨⟨false,439153341⟩,⟨false,439337027⟩⟩,
    ⟨⟨true,20209998⟩,⟨true,20207972⟩⟩, ⟨⟨true,487450⟩,⟨true,487274⟩⟩,
    ⟨⟨false,23744⟩,⟨false,23753⟩⟩, ⟨⟨false,533⟩,⟨false,536⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3708118467248⟩,⟨false,3708181528606⟩⟩,
    ⟨⟨false,129422077283⟩,⟨false,129422768375⟩⟩, ⟨⟨false,822719441⟩,⟨false,822878635⟩⟩,
    ⟨⟨true,15674890⟩,⟨true,15673235⟩⟩, ⟨⟨true,776239⟩,⟨true,776131⟩⟩,
    ⟨⟨false,14917⟩,⟨false,14924⟩⟩, ⟨⟨false,817⟩,⟨false,821⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,942170827545⟩,⟨false,942472932954⟩⟩, [
        ⟨⟨false,938311420805⟩,⟨false,938618950824⟩⟩,
        ⟨⟨true,83585808650⟩,⟨true,83495769447⟩⟩, ⟨⟨false,7687584427⟩,⟨false,7703526631⟩⟩,
        ⟨⟨true,731910095⟩,⟨true,729529341⟩⟩, ⟨⟨false,71054783⟩,⟨false,71384297⟩⟩,
        ⟨⟨true,7117879⟩,⟨true,7074017⟩⟩, ⟨⟨false,717226⟩,⟨false,722962⟩⟩,
        ⟨⟨true,74577⟩,⟨true,73810⟩⟩, ⟨⟨false,7677⟩,⟨false,7803⟩⟩, ⟨⟨true,842⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,942170827545⟩,⟨false,942472932954⟩⟩,
        ⟨⟨true,83952189526⟩,⟨true,83861884938⟩⟩, ⟨⟨false,7723247159⟩,⟨false,7739263720⟩⟩,
        ⟨⟨true,735473764⟩,⟨true,733080196⟩⟩, ⟨⟨false,71414848⟩,⟨false,71746265⟩⟩,
        ⟨⟨true,7155212⟩,⟨true,7111086⟩⟩, ⟨⟨false,721092⟩,⟨false,726857⟩⟩,
        ⟨⟨true,74988⟩,⟨true,74216⟩⟩, ⟨⟨false,7721⟩,⟨false,7850⟩⟩, ⟨⟨true,846⟩,⟨true,793⟩⟩,
        ⟨⟨false,64⟩,⟨false,115⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1620023891872⟩,⟨false,1620408070326⟩⟩, [
        ⟨⟨false,1615733837744⟩,⟨false,1616123729902⟩⟩,
        ⟨⟨true,104939945711⟩,⟨true,104797458050⟩⟩, ⟨⟨false,8545746340⟩,⟨false,8566460178⟩⟩,
        ⟨⟨true,770651218⟩,⟨true,767923422⟩⟩, ⟨⟨false,72874452⟩,⟨false,73228288⟩⟩,
        ⟨⟨true,7209017⟩,⟨true,7163457⟩⟩, ⟨⟨false,721720⟩,⟨false,727606⟩⟩,
        ⟨⟨true,74840⟩,⟨true,74023⟩⟩, ⟨⟨false,7670⟩,⟨false,7844⟩⟩, ⟨⟨true,874⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1620023891872⟩,⟨false,1620408070326⟩⟩,
        ⟨⟨true,105325653190⟩,⟨true,105182837044⟩⟩, ⟨⟨false,8582322154⟩,⟨false,8603117150⟩⟩,
        ⟨⟨true,774260338⟩,⟨true,771519173⟩⟩, ⟨⟨false,73236779⟩,⟨false,73592562⟩⟩,
        ⟨⟨true,7246470⟩,⟨true,7200642⟩⟩, ⟨⟨false,725591⟩,⟨false,731507⟩⟩,
        ⟨⟨true,75251⟩,⟨true,74429⟩⟩, ⟨⟨false,7714⟩,⟨false,7891⟩⟩, ⟨⟨true,878⟩,⟨true,777⟩⟩,
        ⟨⟨false,48⟩,⟨false,147⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2056779876963⟩,⟨false,2057224734602⟩⟩, [
        ⟨⟨false,2052275028300⟩,⟨false,2052725993706⟩⟩,
        ⟨⟨true,93397878205⟩,⟨true,93220641369⟩⟩, ⟨⟨false,8973726249⟩,⟨false,8996453547⟩⟩,
        ⟨⟨true,752491531⟩,⟨true,749622854⟩⟩, ⟨⟨false,73703166⟩,⟨false,74066703⟩⟩,
        ⟨⟨true,7169465⟩,⟨true,7123212⟩⟩, ⟨⟨false,723650⟩,⟨false,729618⟩⟩,
        ⟨⟨true,74762⟩,⟨true,73896⟩⟩, ⟨⟨false,7657⟩,⟨false,7879⟩⟩, ⟨⟨true,890⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2056779876963⟩,⟨false,2057224734602⟩⟩,
        ⟨⟨true,93774445397⟩,⟨true,93596920586⟩⟩, ⟨⟨false,9010718107⟩,⟨false,9033528534⟩⟩,
        ⟨⟨true,756080775⟩,⟨true,753198559⟩⟩, ⟨⟨false,74066474⟩,⟨false,74431972⟩⟩,
        ⟨⟨true,7206871⟩,⟨true,7160348⟩⟩, ⟨⟨false,727523⟩,⟨false,733521⟩⟩,
        ⟨⟨true,75173⟩,⟨true,74302⟩⟩, ⟨⟨false,7701⟩,⟨false,7926⟩⟩, ⟨⟨true,894⟩,⟨true,745⟩⟩,
        ⟨⟨false,32⟩,⟨false,179⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2308800220051⟩,⟨false,2309341487218⟩⟩, [
        ⟨⟨false,2303354147974⟩,⟨false,2303902620317⟩⟩,
        ⟨⟨true,72112952920⟩,⟨true,71910225261⟩⟩, ⟨⟨false,10849314639⟩,⟨false,10875460173⟩⟩,
        ⟨⟨true,581182753⟩,⟨true,577883941⟩⟩, ⟨⟨false,89856723⟩,⟨false,90279459⟩⟩,
        ⟨⟨true,5603434⟩,⟨true,5549265⟩⟩, ⟨⟨false,879069⟩,⟨false,886098⟩⟩,
        ⟨⟨true,59047⟩,⟨true,58014⟩⟩, ⟨⟨false,9258⟩,⟨false,9534⟩⟩, ⟨⟨true,745⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2308800220051⟩,⟨false,2309341487218⟩⟩,
        ⟨⟨true,72403539304⟩,⟨true,72200568390⟩⟩, ⟨⟨false,10894419308⟩,⟨false,10920644549⟩⟩,
        ⟨⟨true,583985617⟩,⟨true,580672082⟩⟩, ⟨⟨false,90298075⟩,⟨false,90723042⟩⟩,
        ⟨⟨true,5632938⟩,⟨true,5578461⟩⟩, ⟨⟨false,883756⟩,⟨false,890818⟩⟩,
        ⟨⟨true,59371⟩,⟨true,58334⟩⟩, ⟨⟨false,9310⟩,⟨false,9590⟩⟩, ⟨⟨true,748⟩,⟨true,551⟩⟩,
        ⟨⟨false,28⟩,⟨false,224⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1970877106136⟩,⟨false,1971878633174⟩⟩, [
        ⟨⟨false,1962349920381⟩,⟨false,1963350754443⟩⟩,
        ⟨⟨true,180032836941⟩,⟨true,179769536320⟩⟩,
        ⟨⟨false,16991579208⟩,⟨false,17036200573⟩⟩, ⟨⟨true,1656711304⟩,⟨true,1650146470⟩⟩,
        ⟨⟨false,163975645⟩,⟨false,164880370⟩⟩, ⟨⟨true,16729663⟩,⟨true,16609251⟩⟩,
        ⟨⟨false,1709221⟩,⟨false,1724945⟩⟩, ⟨⟨true,180246⟩,⟨true,178199⟩⟩,
        ⟨⟨false,18765⟩,⟨false,19060⟩⟩, ⟨⟨true,2051⟩,⟨true,1977⟩⟩,
        ⟨⟨false,192⟩,⟨false,243⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1970877106136⟩,⟨false,1971878633174⟩⟩,
        ⟨⟨true,180862229209⟩,⟨true,180597746781⟩⟩,
        ⟨⟨false,17073887402⟩,⟨false,17118750291⟩⟩, ⟨⟨true,1665087687⟩,⟨true,1658484414⟩⟩,
        ⟨⟨false,164833778⟩,⟨false,165744053⟩⟩, ⟨⟨true,16819911⟩,⟨true,16698734⟩⟩,
        ⟨⟨false,1718655⟩,⟨false,1734478⟩⟩, ⟨⟨true,181265⟩,⟨true,179199⟩⟩,
        ⟨⟨false,18874⟩,⟨false,19168⟩⟩, ⟨⟨true,2063⟩,⟨true,1987⟩⟩,
        ⟨⟨false,194⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2855214996492⟩,⟨false,2856519753811⟩⟩, [
        ⟨⟨false,2846051141527⟩,⟨false,2847354893027⟩⟩,
        ⟨⟨true,210283309105⟩,⟨true,209928012394⟩⟩,
        ⟨⟨false,18260462695⟩,⟨false,18313193044⟩⟩, ⟨⟨true,1715756597⟩,⟨true,1708593434⟩⟩,
        ⟨⟨false,166807575⟩,⟨false,167754665⟩⟩, ⟨⟨true,16874362⟩,⟨true,16750986⟩⟩,
        ⟨⟨false,1716463⟩,⟨false,1732422⟩⟩, ⟨⟨true,180661⟩,⟨true,178559⟩⟩,
        ⟨⟨false,18766⟩,⟨false,19109⟩⟩, ⟨⟨true,2083⟩,⟨true,1961⟩⟩,
        ⟨⟨false,176⟩,⟨false,275⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2855214996492⟩,⟨false,2856519753811⟩⟩,
        ⟨⟨true,211142155962⟩,⟨true,210785550096⟩⟩,
        ⟨⟨false,18344192116⟩,⟨false,18397176478⟩⟩, ⟨⟨true,1724205135⟩,⟨true,1717002534⟩⟩,
        ⟨⟨false,167669351⟩,⟨false,168622067⟩⟩, ⟨⟨true,16964804⟩,⟨true,16840660⟩⟩,
        ⟨⟨false,1725906⟩,⟨false,1741966⟩⟩, ⟨⟨true,181680⟩,⟨true,179560⟩⟩,
        ⟨⟨false,18875⟩,⟨false,19217⟩⟩, ⟨⟨true,2095⟩,⟨true,1971⟩⟩,
        ⟨⟨false,178⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3207737688673⟩,⟨false,3209177158593⟩⟩, [
        ⟨⟨false,3198422783652⟩,⟨false,3199861645619⟩⟩,
        ⟨⟨true,201816926665⟩,⟨true,201428562578⟩⟩,
        ⟨⟨false,18561266618⟩,⟨false,18615511964⟩⟩, ⟨⟨true,1703296780⟩,⟨true,1696040315⟩⟩,
        ⟨⟨false,167367853⟩,⟨false,168321295⟩⟩, ⟨⟨true,16847872⟩,⟨true,16724034⟩⟩,
        ⟨⟨false,1717743⟩,⟨false,1733769⟩⟩, ⟨⟨true,180615⟩,⟨true,178465⟩⟩,
        ⟨⟨false,18751⟩,⟨false,19142⟩⟩, ⟨⟨true,2099⟩,⟨true,1929⟩⟩,
        ⟨⟨false,160⟩,⟨false,307⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3207737688673⟩,⟨false,3209177158593⟩⟩,
        ⟨⟨true,202669504623⟩,⟨true,202279856060⟩⟩,
        ⟨⟨false,18645278264⟩,⟨false,18699776952⟩⟩, ⟨⟨true,1711731995⟩,⟨true,1704436001⟩⟩,
        ⟨⟨false,168230282⟩,⟨false,169189359⟩⟩, ⟨⟨true,16938281⟩,⟨true,16813675⟩⟩,
        ⟨⟨false,1727188⟩,⟨false,1743315⟩⟩, ⟨⟨true,181634⟩,⟨true,179466⟩⟩,
        ⟨⟨false,18860⟩,⟨false,19250⟩⟩, ⟨⟨true,2111⟩,⟨true,1939⟩⟩,
        ⟨⟨false,162⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3332575098196⟩,⟨false,3334101937558⟩⟩, [
        ⟨⟨false,3322812594998⟩,⟨false,3324339434070⟩⟩,
        ⟨⟨true,191490941672⟩,⟨true,191089712306⟩⟩,
        ⟨⟨false,19453047227⟩,⟨false,19509179246⟩⟩, ⟨⟨true,1623278980⟩,⟨true,1615804418⟩⟩,
        ⟨⟨false,174802888⟩,⟨false,175782440⟩⟩, ⟨⟨true,16135433⟩,⟨true,16008182⟩⟩,
        ⟨⟨false,1787837⟩,⟨false,1804334⟩⟩, ⟨⟨true,173574⟩,⟨true,171336⟩⟩,
        ⟨⟨false,19452⟩,⟨false,19895⟩⟩, ⟨⟨true,2047⟩,⟨true,1828⟩⟩,
        ⟨⟨false,148⟩,⟨false,343⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3332575098196⟩,⟨false,3334101937558⟩⟩,
        ⟨⟨true,192303361706⟩,⟨true,191900858085⟩⟩,
        ⟨⟨false,19540791628⟩,⟨false,19597177177⟩⟩, ⟨⟨true,1631356307⟩,⟨true,1623842073⟩⟩,
        ⟨⟨false,175700542⟩,⟨false,176685793⟩⟩, ⟨⟨true,16222301⟩,⟨true,16094261⟩⟩,
        ⟨⟨false,1797645⟩,⟨false,1814246⟩⟩, ⟨⟨true,174558⟩,⟨true,172299⟩⟩,
        ⟨⟨false,19565⟩,⟨false,20007⟩⟩, ⟨⟨true,2058⟩,⟨true,1838⟩⟩,
        ⟨⟨false,150⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,120259084288⟩,⟨false,137438953472⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,120259084288⟩,⟨false,137438953472⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z41B1
