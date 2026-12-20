import Discharge.CalEarly.P1Z38D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P1Z38B1

open CalLinksKernel CalLinksBands CalLinksBandsMid P1Z38D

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

private def midA : Iv := ⟨⟨false,7292052011240⟩,⟨false,7295312322818⟩⟩
private def halfA : Iv := ⟨⟨false,3666352694412⟩,⟨false,3666391754757⟩⟩
private def midB : Iv := ⟨⟨false,14756583912846⟩,⟨false,14759960767584⟩⟩
private def halfB : Iv := ⟨⟨false,3798179207190⟩,⟨false,3798256690016⟩⟩
private def midDiff : Iv := ⟨⟨true,7464648444770⟩,⟨true,7464531901604⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3707803581285⟩,⟨true,3707740560557⟩⟩,
    ⟨⟨false,128643761256⟩,⟨false,128643847583⟩⟩, ⟨⟨false,438052179⟩,⟨false,438235791⟩⟩,
    ⟨⟨true,20222110⟩,⟨true,20220088⟩⟩, ⟨⟨true,486426⟩,⟨true,486250⟩⟩,
    ⟨⟨false,23771⟩,⟨false,23780⟩⟩, ⟨⟨false,532⟩,⟨false,535⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3707740618326⟩,⟨false,3707803578831⟩⟩,
    ⟨⟨false,129417938988⟩,⟨false,129418627846⟩⟩, ⟨⟨false,821764851⟩,⟨false,821924004⟩⟩,
    ⟨⟨true,15684733⟩,⟨true,15683083⟩⟩, ⟨⟨true,775621⟩,⟨true,775513⟩⟩,
    ⟨⟨false,14934⟩,⟨false,14941⟩⟩, ⟨⟨false,817⟩,⟨false,820⟩⟩, ⟨⟨true,9⟩,⟨true,7⟩⟩,
    ⟨⟨true,3⟩,⟨true,1⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,940445300049⟩,⟨false,940746954495⟩⟩, [
        ⟨⟨false,936593466266⟩,⟨false,936900488281⟩⟩,
        ⟨⟨true,83426978608⟩,⟨true,83337656743⟩⟩, ⟨⟨false,7672595063⟩,⟨false,7688411300⟩⟩,
        ⟨⟨true,730434629⟩,⟨true,728071640⟩⟩, ⟨⟨false,70909934⟩,⟨false,71237135⟩⟩,
        ⟨⟨true,7102935⟩,⟨true,7059363⟩⟩, ⟨⟨false,715723⟩,⟨false,721415⟩⟩,
        ⟨⟨true,74416⟩,⟨true,73654⟩⟩, ⟨⟨false,7662⟩,⟨false,7788⟩⟩, ⟨⟨true,839⟩,⟨true,788⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,11⟩⟩], [
        ⟨⟨false,940445300049⟩,⟨false,940746954495⟩⟩,
        ⟨⟨true,83792624784⟩,⟨true,83703036652⟩⟩, ⟨⟨false,7708184707⟩,⟨false,7724075090⟩⟩,
        ⟨⟨true,733990850⟩,⟨true,731615101⟩⟩, ⟨⟨false,71269242⟩,⟨false,71598332⟩⟩,
        ⟨⟨true,7140183⟩,⟨true,7096350⟩⟩, ⟨⟨false,719576⟩,⟨false,725312⟩⟩,
        ⟨⟨true,74828⟩,⟨true,74062⟩⟩, ⟨⟨false,7702⟩,⟨false,7831⟩⟩, ⟨⟨true,846⟩,⟨true,791⟩⟩,
        ⟨⟨false,64⟩,⟨false,113⟩⟩, ⟨⟨true,39⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1617862281440⟩,⟨false,1618245719682⟩⟩, [
        ⟨⟨false,1613580208327⟩,⟨false,1613969318720⟩⟩,
        ⟨⟨true,104762605773⟩,⟨true,104621255885⟩⟩, ⟨⟨false,8529939913⟩,⟨false,8550499717⟩⟩,
        ⟨⟨true,769134919⟩,⟨true,766426676⟩⟩, ⟨⟨false,72727669⟩,⟨false,73079078⟩⟩,
        ⟨⟨true,7193969⟩,⟨true,7148704⟩⟩, ⟨⟨false,720210⟩,⟨false,726053⟩⟩,
        ⟨⟨true,74679⟩,⟨true,73867⟩⟩, ⟨⟨false,7655⟩,⟨false,7829⟩⟩, ⟨⟨true,871⟩,⟨true,772⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,27⟩⟩], [
        ⟨⟨false,1617862281440⟩,⟨false,1618245719682⟩⟩,
        ⟨⟨true,105147558593⟩,⟨true,105005879291⟩⟩, ⟨⟨false,8566441648⟩,⟨false,8587082390⟩⟩,
        ⟨⟨true,772736539⟩,⟨true,770014984⟩⟩, ⟨⟨false,73089240⟩,⟨false,73442579⟩⟩,
        ⟨⟨true,7231337⟩,⟨true,7185809⟩⟩, ⟨⟨false,724071⟩,⟨false,729956⟩⟩,
        ⟨⟨true,75091⟩,⟨true,74275⟩⟩, ⟨⟨false,7695⟩,⟨false,7872⟩⟩, ⟨⟨true,878⟩,⟨true,775⟩⟩,
        ⟨⟨false,48⟩,⟨false,145⟩⟩, ⟨⟨true,71⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,2054862858356⟩,⟨false,2055306835242⟩⟩, [
        ⟨⟨false,2050365794257⟩,⟨false,2050815831348⟩⟩,
        ⟨⟨true,93211050029⟩,⟨true,93035172060⟩⟩, ⟨⟨false,8958323421⟩,⟨false,8980886892⟩⟩,
        ⟨⟨true,750956700⟩,⟨true,748108084⟩⟩, ⟨⟨false,73557277⟩,⟨false,73918360⟩⟩,
        ⟨⟨true,7154373⟩,⟨true,7108418⟩⟩, ⟨⟨false,722142⟩,⟨false,728067⟩⟩,
        ⟨⟨true,74601⟩,⟨true,73740⟩⟩, ⟨⟨false,7642⟩,⟨false,7864⟩⟩, ⟨⟨true,887⟩,⟨true,740⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,59⟩⟩], [
        ⟨⟨false,2054862858356⟩,⟨false,2055306835242⟩⟩,
        ⟨⟨true,93586853445⟩,⟨true,93410686516⟩⟩, ⟨⟨false,8995241634⟩,⟨false,9017888019⟩⟩,
        ⟨⟨true,754538427⟩,⟨true,751676320⟩⟩, ⟨⟨false,73919827⟩,⟨false,74282852⟩⟩,
        ⟨⟨true,7191693⟩,⟨true,7145470⟩⟩, ⟨⟨false,726006⟩,⟨false,731974⟩⟩,
        ⟨⟨true,75013⟩,⟨true,74148⟩⟩, ⟨⟨false,7682⟩,⟨false,7907⟩⟩, ⟨⟨true,894⟩,⟨true,743⟩⟩,
        ⟨⟨false,32⟩,⟨false,177⟩⟩, ⟨⟨true,87⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2307331528340⟩,⟨false,2307871946734⟩⟩, [
        ⟨⟨false,2301891453564⟩,⟨false,2302439020101⟩⟩,
        ⟨⟨true,71886815374⟩,⟨true,71685534778⟩⟩, ⟨⟨false,10837496184⟩,⟨false,10863460871⟩⟩,
        ⟨⟨true,579310840⟩,⟨true,576034126⟩⟩, ⟨⟨false,89743409⟩,⟨false,90163466⟩⟩,
        ⟨⟨true,5585118⟩,⟨true,5531275⟩⟩, ⟨⟨false,877887⟩,⟨false,884868⟩⟩,
        ⟨⟨true,58852⟩,⟨true,57826⟩⟩, ⟨⟨false,9246⟩,⟨false,9522⟩⟩, ⟨⟨true,741⟩,⟨true,546⟩⟩,
        ⟨⟨false,28⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,91⟩⟩], [
        ⟨⟨false,2307331528340⟩,⟨false,2307871946734⟩⟩,
        ⟨⟨true,72176469706⟩,⟨true,71974944551⟩⟩, ⟨⟨false,10882543481⟩,⟨false,10908587653⟩⟩,
        ⟨⟨true,582104576⟩,⟨true,578813189⟩⟩, ⟨⟨false,90184161⟩,⟨false,90606434⟩⟩,
        ⟨⟨true,5614524⟩,⟨true,5560367⟩⟩, ⟨⟨false,882566⟩,⟨false,889596⟩⟩,
        ⟨⟨true,59175⟩,⟨true,58148⟩⟩, ⟨⟨false,9294⟩,⟨false,9575⟩⟩, ⟨⟨true,748⟩,⟨true,548⟩⟩,
        ⟨⟨false,29⟩,⟨false,222⟩⟩, ⟨⟨true,103⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,1966686962653⟩,⟨false,1967684698531⟩⟩, [
        ⟨⟨false,1958179485803⟩,⟨false,1959176528743⟩⟩,
        ⟨⟨true,179632505569⟩,⟨true,179370214183⟩⟩,
        ⟨⟨false,16952346273⟩,⟨false,16996800259⟩⟩, ⟨⟨true,1652746926⟩,⟨true,1646206292⟩⟩,
        ⟨⟨false,163572566⟩,⟨false,164474003⟩⟩, ⟨⟨true,16687360⟩,⟨true,16567380⟩⟩,
        ⟨⟨false,1704813⟩,⟨false,1720485⟩⟩, ⟨⟨true,179769⟩,⟨true,177729⟩⟩,
        ⟨⟨false,18714⟩,⟨false,19010⟩⟩, ⟨⟨true,2046⟩,⟨true,1971⟩⟩,
        ⟨⟨false,191⟩,⟨false,242⟩⟩, ⟨⟨true,51⟩,⟨true,2⟩⟩], [
        ⟨⟨false,1966686962653⟩,⟨false,1967684698531⟩⟩,
        ⟨⟨true,180459914532⟩,⟨true,180196445149⟩⟩,
        ⟨⟨false,17034451954⟩,⟨false,17079146659⟩⟩, ⟨⟨true,1661102141⟩,⟨true,1654523197⟩⟩,
        ⟨⟨false,164428487⟩,⟨false,165335453⟩⟩, ⟨⟨true,16777366⟩,⟨true,16656627⟩⟩,
        ⟨⟨false,1714222⟩,⟨false,1729992⟩⟩, ⟨⟨true,180786⟩,⟨true,178729⟩⟩,
        ⟨⟨false,18823⟩,⟨false,19120⟩⟩, ⟨⟨true,2058⟩,⟨true,1982⟩⟩,
        ⟨⟨false,193⟩,⟨false,243⟩⟩, ⟨⟨true,52⟩,⟨true,2⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,2850330508108⟩,⟨false,2851630468035⟩⟩, [
        ⟨⟨false,2841187098904⟩,⟨false,2842486052275⟩⟩,
        ⟨⟨true,209851984876⟩,⟨true,209497929852⟩⟩,
        ⟨⟨false,18219766943⟩,⟨false,18272311618⟩⟩, ⟨⟨true,1711717995⟩,⟨true,1704580344⟩⟩,
        ⟨⟨false,166400746⟩,⟨false,167344459⟩⟩, ⟨⟨true,16831852⟩,⟨true,16708921⟩⟩,
        ⟨⟨false,1712042⟩,⟨false,1727951⟩⟩, ⟨⟨true,180184⟩,⟨true,178087⟩⟩,
        ⟨⟨false,18715⟩,⟨false,19059⟩⟩, ⟨⟨true,2078⟩,⟨true,1955⟩⟩,
        ⟨⟨false,175⟩,⟨false,274⟩⟩, ⟨⟨true,83⟩,⟨false,14⟩⟩], [
        ⟨⟨false,2850330508108⟩,⟨false,2851630468035⟩⟩,
        ⟨⟨true,210708811525⟩,⟨true,210353451350⟩⟩,
        ⟨⟨false,18303291968⟩,⟨false,18356089821⟩⟩, ⟨⟨true,1720145264⟩,⟨true,1712968309⟩⟩,
        ⟨⟨false,167260307⟩,⟨false,168209619⟩⟩, ⟨⟨true,16922057⟩,⟨true,16798353⟩⟩,
        ⟨⟨false,1721464⟩,⟨false,1737470⟩⟩, ⟨⟨true,181201⟩,⟨true,179088⟩⟩,
        ⟨⟨false,18824⟩,⟨false,19169⟩⟩, ⟨⟨true,2090⟩,⟨true,1966⟩⟩,
        ⟨⟨false,177⟩,⟨false,275⟩⟩, ⟨⟨true,84⟩,⟨false,14⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,3203059906320⟩,⟨false,3204494328082⟩⟩, [
        ⟨⟨false,3193765301281⟩,⟨false,3195199113620⟩⟩,
        ⟨⟨true,201378340808⟩,⟨true,200991245980⟩⟩,
        ⟨⟨false,18520863390⟩,⟨false,18574922311⟩⟩, ⟨⟨true,1699245324⟩,⟨true,1692014361⟩⟩,
        ⟨⟨false,166961623⟩,⟨false,167911687⟩⟩, ⟨⟨true,16805334⟩,⟨true,16681941⟩⟩,
        ⟨⟨false,1713324⟩,⟨false,1729300⟩⟩, ⟨⟨true,180138⟩,⟨true,177993⟩⟩,
        ⟨⟨false,18700⟩,⟨false,19092⟩⟩, ⟨⟨true,2094⟩,⟨true,1923⟩⟩,
        ⟨⟨false,159⟩,⟨false,306⟩⟩, ⟨⟨true,99⟩,⟨false,46⟩⟩], [
        ⟨⟨false,3203059906320⟩,⟨false,3204494328082⟩⟩,
        ⟨⟨true,202228892115⟩,⟨true,201840516835⟩⟩,
        ⟨⟨false,18604670936⟩,⟨false,18658982366⟩⟩, ⟨⟨true,1707659261⟩,⟨true,1700388893⟩⟩,
        ⟨⟨false,167821838⟩,⟨false,168777509⟩⟩, ⟨⟨true,16895505⟩,⟨true,16771339⟩⟩,
        ⟨⟨false,1722747⟩,⟨false,1738821⟩⟩, ⟨⟨true,181155⟩,⟨true,178994⟩⟩,
        ⟨⟨false,18809⟩,⟨false,19202⟩⟩, ⟨⟨true,2106⟩,⟨true,1934⟩⟩,
        ⟨⟨false,161⟩,⟨false,307⟩⟩, ⟨⟨true,100⟩,⟨false,46⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,3328145585793⟩,⟨false,3329667403067⟩⟩, [
        ⟨⟨false,3318402451515⟩,⟨false,3319924267158⟩⟩,
        ⟨⟨true,191031331966⟩,⟨true,190631357860⟩⟩,
        ⟨⟨false,19414501308⟩,⟨false,19470448240⟩⟩, ⟨⟨true,1619057567⟩,⟨true,1611608380⟩⟩,
        ⟨⟨false,174412699⟩,⟨false,175388898⟩⟩, ⟨⟨true,16091343⟩,⟨true,15964529⟩⟩,
        ⟨⟨false,1783571⟩,⟨false,1800019⟩⟩, ⟨⟨true,173082⟩,⟨true,170850⟩⟩,
        ⟨⟨false,19402⟩,⟨false,19848⟩⟩, ⟨⟨true,2042⟩,⟨true,1822⟩⟩,
        ⟨⟨false,147⟩,⟨false,342⟩⟩, ⟨⟨true,115⟩,⟨false,78⟩⟩], [
        ⟨⟨false,3328145585793⟩,⟨false,3329667403067⟩⟩,
        ⟨⟨true,191841640143⟩,⟨true,191440395809⟩⟩,
        ⟨⟨false,19502049658⟩,⟨false,19558249275⟩⟩, ⟨⟨true,1627112835⟩,⟨true,1619624102⟩⟩,
        ⟨⟨false,175308210⟩,⟨false,176290086⟩⟩, ⟨⟨true,16177960⟩,⟨true,16050361⟩⟩,
        ⟨⟨false,1793360⟩,⟨false,1809907⟩⟩, ⟨⟨true,174061⟩,⟨true,171813⟩⟩,
        ⟨⟨false,19516⟩,⟨false,19961⟩⟩, ⟨⟨true,2053⟩,⟨true,1832⟩⟩,
        ⟨⟨false,149⟩,⟨false,343⟩⟩, ⟨⟨true,116⟩,⟨false,78⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,17179869184⟩,⟨false,34359738368⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 1 bands d0 d1 θ :=
    enclose (p := 1) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,17179869184⟩,⟨false,34359738368⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P1Z38B1
