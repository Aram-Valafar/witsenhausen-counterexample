import Discharge.CalEarly.P0Z27D
import Discharge.CalEarly.Band

namespace Witsenhausen.Anchor.Discharge.CalEarly.P0Z27B0

open CalLinksKernel CalLinksBands CalLinksBandsMid P0Z27D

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

private def midA : Iv := ⟨⟨false,173946175488⟩,⟨false,177167400960⟩⟩
private def halfA : Iv := ⟨⟨false,3622503121144⟩,⟨false,3622504057082⟩⟩
private def midB : Iv := ⟨⟨false,7464896233683⟩,⟨false,7468158380598⟩⟩
private def halfB : Iv := ⟨⟨false,3668446937050⟩,⟨false,3668486922557⟩⟩
private def midDiff : Iv := ⟨⟨true,7290990979638⟩,⟨true,7290950058195⟩⟩
private def cA : Fin 16 → Iv := ![
    ⟨⟨true,3612147103285⟩,⟨true,3612123995384⟩⟩,
    ⟨⟨false,128620072617⟩,⟨false,128620073861⟩⟩, ⟨⟨false,10813125⟩,⟨false,11013382⟩⟩,
    ⟨⟨true,22855478⟩,⟨true,22855409⟩⟩, ⟨⟨true,13311⟩,⟨true,13066⟩⟩,
    ⟨⟨false,30105⟩,⟨false,30107⟩⟩, ⟨⟨false,15⟩,⟨false,17⟩⟩, ⟨⟨true,22⟩,⟨true,21⟩⟩,
    ⟨⟨true,1⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]
private def cB : Fin 16 → Iv := ![
    ⟨⟨false,3612124017433⟩,⟨false,3612147100581⟩⟩,
    ⟨⟨false,128648529898⟩,⟨false,128648623893⟩⟩, ⟨⟨false,447763732⟩,⟨false,447948000⟩⟩,
    ⟨⟨true,20114659⟩,⟨true,20112616⟩⟩, ⟨⟨true,495412⟩,⟨true,495233⟩⟩,
    ⟨⟨false,23530⟩,⟨false,23540⟩⟩, ⟨⟨false,539⟩,⟨false,543⟩⟩, ⟨⟨true,15⟩,⟨true,13⟩⟩,
    ⟨⟨true,2⟩,⟨true,0⟩⟩, ⟨⟨false,0⟩,⟨false,1⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩,
    ⟨⟨false,0⟩,⟨false,0⟩⟩, ⟨⟨false,0⟩,⟨false,0⟩⟩]

private def accA0 : BandAcc :=
    ⟨true, ⟨⟨false,492475447518⟩,⟨false,492630735460⟩⟩, [
        ⟨⟨false,490546192958⟩,⟨false,490702037559⟩⟩,
        ⟨⟨true,42683080543⟩,⟨true,42655711165⟩⟩, ⟨⟨false,3847579304⟩,⟨false,3851066504⟩⟩,
        ⟨⟨true,359255649⟩,⟨true,358683512⟩⟩, ⟨⟨false,34419509⟩,⟨false,34505298⟩⟩,
        ⟨⟨true,3397648⟩,⟨true,3385474⟩⟩, ⟨⟨false,339943⟩,⟨false,341634⟩⟩,
        ⟨⟨true,34967⟩,⟨true,34712⟩⟩, ⟨⟨false,3580⟩,⟨false,3645⟩⟩, ⟨⟨true,405⟩,⟨true,355⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩], [
        ⟨⟨false,492475447518⟩,⟨false,492630735460⟩⟩,
        ⟨⟨true,42862945286⟩,⟨true,42835665306⟩⟩, ⟨⟨false,3864840630⟩,⟨false,3868352926⟩⟩,
        ⟨⟨true,360957851⟩,⟨true,360381593⟩⟩, ⟨⟨false,34590051⟩,⟨false,34676449⟩⟩,
        ⟨⟨true,3415158⟩,⟨true,3402901⟩⟩, ⟨⟨false,341752⟩,⟨false,343450⟩⟩,
        ⟨⟨true,35156⟩,⟨true,34903⟩⟩, ⟨⟨false,3602⟩,⟨false,3666⟩⟩, ⟨⟨true,405⟩,⟨true,357⟩⟩,
        ⟨⟨false,20⟩,⟨false,68⟩⟩, ⟨⟨true,33⟩,⟨false,15⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepA0 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            BandAcc.zero ((grid.drop 0).take 17) = accA0 := by
    decide +kernel

private def accA16 : BandAcc :=
    ⟨true, ⟨⟨false,1035244105933⟩,⟨false,1035470166892⟩⟩, [
        ⟨⟨false,1033008806904⟩,⟨false,1033236276300⟩⟩,
        ⟨⟨true,58442432217⟩,⟨true,58399932894⟩⟩, ⟨⟨false,4457566265⟩,⟨false,4462931230⟩⟩,
        ⟨⟨true,386026861⟩,⟨true,385304899⟩⟩, ⟨⟨false,35658968⟩,⟨false,35755927⟩⟩,
        ⟨⟨true,3458567⟩,⟨true,3445555⟩⟩, ⟨⟨false,342922⟩,⟨false,344707⟩⟩,
        ⟨⟨true,35149⟩,⟨true,34844⟩⟩, ⟨⟨false,3570⟩,⟨false,3683⟩⟩, ⟨⟨true,437⟩,⟨true,339⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩], [
        ⟨⟨false,1035244105933⟩,⟨false,1035470166892⟩⟩,
        ⟨⟨true,58635624036⟩,⟨true,58593271379⟩⟩, ⟨⟨false,4475448671⟩,⟨false,4480842367⟩⟩,
        ⟨⟨true,387759470⟩,⟨true,387033115⟩⟩, ⟨⟨false,35831013⟩,⟨false,35928600⟩⟩,
        ⟨⟨true,3476154⟩,⟨true,3463060⟩⟩, ⟨⟨false,344736⟩,⟨false,346527⟩⟩,
        ⟨⟨true,35339⟩,⟨true,35036⟩⟩, ⟨⟨false,3592⟩,⟨false,3704⟩⟩, ⟨⟨true,437⟩,⟨true,341⟩⟩,
        ⟨⟨false,4⟩,⟨false,100⟩⟩, ⟨⟨true,65⟩,⟨false,31⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepA16 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA0 ((grid.drop 16).take 17) = accA16 := by
    decide +kernel

private def accA32 : BandAcc :=
    ⟨true, ⟨⟨false,1572383234845⟩,⟨false,1572678797121⟩⟩, [
        ⟨⟨false,1569846570501⟩,⟨false,1570144372781⟩⟩,
        ⟨⟨true,42913957958⟩,⟨true,42856101586⟩⟩, ⟨⟨false,5058241877⟩,⟨false,5065441457⟩⟩,
        ⟨⟨true,359835002⟩,⟨true,358966453⟩⟩, ⟨⟨false,36877788⟩,⟨false,36985686⟩⟩,
        ⟨⟨true,3399505⟩,⟨true,3385672⟩⟩, ⟨⟨false,345851⟩,⟨false,347728⟩⟩,
        ⟨⟨true,35018⟩,⟨true,34665⟩⟩, ⟨⟨false,3560⟩,⟨false,3721⟩⟩, ⟨⟨true,453⟩,⟨true,307⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩], [
        ⟨⟨false,1572383234845⟩,⟨false,1572678797121⟩⟩,
        ⟨⟨true,43093981626⟩,⟨true,43036328210⟩⟩, ⟨⟨false,5076735035⟩,⟨false,5083966875⟩⟩,
        ⟨⟨true,361537992⟩,⟨true,360664781⟩⟩, ⟨⟨false,37051312⟩,⟨false,37159854⟩⟩,
        ⟨⟨true,3417018⟩,⟨true,3403102⟩⟩, ⟨⟨false,347669⟩,⟨false,349551⟩⟩,
        ⟨⟨true,35208⟩,⟨true,34857⟩⟩, ⟨⟨false,3582⟩,⟨false,3742⟩⟩, ⟨⟨true,453⟩,⟨true,309⟩⟩,
        ⟨⟨true,12⟩,⟨false,132⟩⟩, ⟨⟨true,81⟩,⟨false,63⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepA32 :
        evalBandSPtsMid midA halfA cA BA.c0 BA.R
            accA16 ((grid.drop 32).take 17) = accA32 := by
    decide +kernel

private def accA48 : BandAcc :=
    ⟨true, ⟨⟨false,2049693203363⟩,⟨false,2050138094801⟩⟩, [
        ⟨⟨false,2045289876036⟩,⟨false,2045737521400⟩⟩,
        ⟨⟨true,1608645230⟩,⟨true,1524004017⟩⟩, ⟨⟨false,8781051296⟩,⟨false,8791577515⟩⟩,
        ⟨⟨true,13019676⟩,⟨true,11604546⟩⟩, ⟨⟨false,70140118⟩,⟨false,70330136⟩⟩,
        ⟨⟨true,129221⟩,⟨true,103715⟩⟩, ⟨⟨false,674128⟩,⟨false,677631⟩⟩,
        ⟨⟨true,1502⟩,⟨true,907⟩⟩, ⟨⟨false,7014⟩,⟨false,7240⟩⟩, ⟨⟨true,112⟩,⟨false,84⟩⟩,
        ⟨⟨false,5⟩,⟨false,198⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩], [
        ⟨⟨false,2049693203363⟩,⟨false,2050138094801⟩⟩,
        ⟨⟨true,1614672898⟩,⟨true,1530317636⟩⟩, ⟨⟨false,8816227097⟩,⟨false,8826806090⟩⟩,
        ⟨⟨true,13082358⟩,⟨true,11658638⟩⟩, ⟨⟨false,70478334⟩,⟨false,70669576⟩⟩,
        ⟨⟨true,129906⟩,⟨true,104243⟩⟩, ⟨⟨false,677693⟩,⟨false,681206⟩⟩,
        ⟨⟨true,1509⟩,⟨true,914⟩⟩, ⟨⟨false,7055⟩,⟨false,7278⟩⟩, ⟨⟨true,109⟩,⟨false,84⟩⟩,
        ⟨⟨false,6⟩,⟨false,199⟩⟩, ⟨⟨true,96⟩,⟨false,96⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
    ⟨true, ⟨⟨false,955815115015⟩,⟨false,956120862865⟩⟩, [
        ⟨⟨false,951899140384⟩,⟨false,952207195400⟩⟩,
        ⟨⟨true,84805097929⟩,⟨true,84748564597⟩⟩, ⟨⟨false,7806539738⟩,⟨false,7816524283⟩⟩,
        ⟨⟨true,742674970⟩,⟨true,741114187⟩⟩, ⟨⟨false,72207484⟩,⟨false,72433646⟩⟩,
        ⟨⟨true,7222118⟩,⟨true,7190790⟩⟩, ⟨⟨false,729236⟩,⟨false,733474⟩⟩,
        ⟨⟨true,75651⟩,⟨true,75059⟩⟩, ⟨⟨false,7812⟩,⟨false,7916⟩⟩, ⟨⟨true,857⟩,⟨true,806⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩], [
        ⟨⟨false,955815115015⟩,⟨false,956120862865⟩⟩,
        ⟨⟨true,85177156508⟩,⟨true,85120205263⟩⟩, ⟨⟨false,7842753582⟩,⟨false,7852814162⟩⟩,
        ⟨⟨true,746293498⟩,⟨true,744720984⟩⟩, ⟨⟨false,72573301⟩,⟨false,72801152⟩⟩,
        ⟨⟨true,7260015⟩,⟨true,7228456⟩⟩, ⟨⟨false,733161⟩,⟨false,737435⟩⟩,
        ⟨⟨true,76067⟩,⟨true,75477⟩⟩, ⟨⟨false,7854⟩,⟨false,7961⟩⟩, ⟨⟨true,860⟩,⟨true,809⟩⟩,
        ⟨⟨false,65⟩,⟨false,115⟩⟩, ⟨⟨true,38⟩,⟨false,10⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩,
        ⟨⟨true,32⟩,⟨false,16⟩⟩, ⟨⟨true,16⟩,⟨false,32⟩⟩]⟩

private theorem stepB0 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            BandAcc.zero ((grid.drop 0).take 17) = accB0 := by
    decide +kernel

private def accB16 : BandAcc :=
    ⟨true, ⟨⟨false,1637100361224⟩,⟨false,1637490486194⟩⟩, [
        ⟨⟨false,1632751323091⟩,⟨false,1633143120121⟩⟩,
        ⟨⟨true,106278485149⟩,⟨true,106194038449⟩⟩, ⟨⟨false,8671222570⟩,⟨false,8684443137⟩⟩,
        ⟨⟨true,781636440⟩,⟨true,779821123⟩⟩, ⟨⟨false,74042719⟩,⟨false,74287696⟩⟩,
        ⟨⟨true,7313726⟩,⟨true,7281023⟩⟩, ⟨⟨false,733771⟩,⟨false,738139⟩⟩,
        ⟨⟨true,75915⟩,⟨true,75274⟩⟩, ⟨⟨false,7805⟩,⟨false,7957⟩⟩, ⟨⟨true,889⟩,⟨true,790⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩], [
        ⟨⟨false,1637100361224⟩,⟨false,1637490486194⟩⟩,
        ⟨⟨true,106670012188⟩,⟨true,106585067586⟩⟩, ⟨⟨false,8708355864⟩,⟨false,8721659359⟩⟩,
        ⟨⟨true,785300719⟩,⟨true,783473149⟩⟩, ⟨⟨false,74410816⟩,⟨false,74657521⟩⟩,
        ⟨⟨true,7351742⟩,⟨true,7318806⟩⟩, ⟨⟨false,737702⟩,⟨false,742106⟩⟩,
        ⟨⟨true,76332⟩,⟨true,75692⟩⟩, ⟨⟨false,7847⟩,⟨false,8002⟩⟩, ⟨⟨true,892⟩,⟨true,793⟩⟩,
        ⟨⟨false,49⟩,⟨false,147⟩⟩, ⟨⟨true,70⟩,⟨false,26⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩,
        ⟨⟨true,64⟩,⟨false,32⟩⟩, ⟨⟨true,32⟩,⟨false,64⟩⟩]⟩

private theorem stepB16 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB0 ((grid.drop 16).take 17) = accB16 := by
    decide +kernel

private def accB32 : BandAcc :=
    ⟨true, ⟨⟨false,2071944744619⟩,⟨false,2072396660574⟩⟩, [
        ⟨⟨false,2067382467262⟩,⟨false,2067836027030⟩⟩,
        ⟨⟨true,94793583533⟩,⟨true,94690436174⟩⟩, ⟨⟨false,9096947091⟩,⟨false,9111317916⟩⟩,
        ⟨⟨true,763571567⟩,⟨true,761663692⟩⟩, ⟨⟨false,74867303⟩,⟨false,75119225⟩⟩,
        ⟨⟨true,7274357⟩,⟨true,7241121⟩⟩, ⟨⟨false,735694⟩,⟨false,740134⟩⟩,
        ⟨⟨true,75837⟩,⟨true,75148⟩⟩, ⟨⟨false,7792⟩,⟨false,7992⟩⟩, ⟨⟨true,905⟩,⟨true,758⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩], [
        ⟨⟨false,2071944744619⟩,⟨false,2072396660574⟩⟩,
        ⟨⟨true,95176033916⟩,⟨true,95072420912⟩⟩, ⟨⟨false,9134493681⟩,⟨false,9148949386⟩⟩,
        ⟨⟨true,767216095⟩,⟨true,765295814⟩⟩, ⟨⟨false,75236375⟩,⟨false,75490034⟩⟩,
        ⟨⟨true,7312324⟩,⟨true,7278854⟩⟩, ⟨⟨false,739627⟩,⟨false,744103⟩⟩,
        ⟨⟨true,76254⟩,⟨true,75566⟩⟩, ⟨⟨false,7834⟩,⟨false,8037⟩⟩, ⟨⟨true,908⟩,⟨true,761⟩⟩,
        ⟨⟨false,33⟩,⟨false,179⟩⟩, ⟨⟨true,86⟩,⟨false,58⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩,
        ⟨⟨true,80⟩,⟨false,64⟩⟩, ⟨⟨true,48⟩,⟨false,96⟩⟩]⟩

private theorem stepB32 :
        evalBandSPtsMid midB halfB cB BB.c0 BB.R
            accB16 ((grid.drop 32).take 17) = accB32 := by
    decide +kernel

private def accB48 : BandAcc :=
    ⟨true, ⟨⟨false,2320477519261⟩,⟨false,2321025597662⟩⟩, [
        ⟨⟨false,2314987952782⟩,⟨false,2315537987717⟩⟩,
        ⟨⟨true,73804689749⟩,⟨true,73685565581⟩⟩, ⟨⟨false,10946306789⟩,⟨false,10962505012⟩⟩,
        ⟨⟨true,594666326⟩,⟨true,592540002⟩⟩, ⟨⟨false,90794107⟩,⟨false,91079263⟩⟩,
        ⟨⟨true,5730244⟩,⟨true,5692171⟩⟩, ⟨⟨false,888953⟩,⟨false,894091⟩⟩,
        ⟨⟨true,60337⟩,⟨true,59524⟩⟩, ⟨⟨false,9368⟩,⟨false,9622⟩⟩, ⟨⟨true,763⟩,⟨true,567⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩], [
        ⟨⟨false,2320477519261⟩,⟨false,2321025597662⟩⟩,
        ⟨⟨true,74102434557⟩,⟨true,73982854163⟩⟩, ⟨⟨false,10991845966⟩,⟨false,11008125784⟩⟩,
        ⟨⟨true,597536074⟩,⟨true,595396478⟩⟩, ⟨⟨false,91240074⟩,⟨false,91527185⟩⟩,
        ⟨⟨true,5760425⟩,⟨true,5722089⟩⟩, ⟨⟨false,893687⟩,⟨false,898866⟩⟩,
        ⟨⟨true,60670⟩,⟨true,59859⟩⟩, ⟨⟨false,9421⟩,⟨false,9674⟩⟩, ⟨⟨true,765⟩,⟨true,569⟩⟩,
        ⟨⟨false,29⟩,⟨false,223⟩⟩, ⟨⟨true,102⟩,⟨false,90⟩⟩, ⟨⟨true,64⟩,⟨false,128⟩⟩,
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
        (hz : (⟨⟨false,927712935936⟩,⟨false,944892805120⟩⟩ : Iv).Has (16 * θ / 3)) :
        Enclosed 0 bands d0 d1 θ :=
    enclose (p := 0) (d := bands) (d0 := d0) (d1 := d1)
        (z := ⟨⟨false,927712935936⟩,⟨false,944892805120⟩⟩)
        (mA := midA) (mB := midB) (hA := halfA) (hB := halfB)
        (diff := midDiff) (ca := cA) (cb := cB) (grid := grid.drop 0)
        (aa := accA48) (ab := accB48)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        integralA integralB
        (by decide +kernel) (by decide +kernel) (by decide +kernel)
        (by decide +kernel) hz

end Witsenhausen.Anchor.Discharge.CalEarly.P0Z27B0
